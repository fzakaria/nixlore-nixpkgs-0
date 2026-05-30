From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Sat, 30 May 2026 04:20:11 +0000
Message-ID: <513796.rc3328048303@nixpkgs.nixlore.dev>
In-Reply-To: <513796.patch.701d8bd46b52@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev> <513796.patch.701d8bd46b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#discussion_r3328048303
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -81,6 +81,8 @@ let
>        str
>        ;
>    };
> +
> +  json2x = pkgs.callPackage ./formats/json2x/package.nix { };

For cross:
```suggestion
  json2x = pkgs.buildPackages.callPackage ./formats/json2x/package.nix { };
```

Opened https://github.com/NixOS/nixpkgs/pull/525835
