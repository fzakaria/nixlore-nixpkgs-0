From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caelestia-shell, caelestia-cli: init at 2.3.0
Date: Fri, 14 Aug 2026 14:17:49 +0000
Message-ID: <552624.rc3784478043@nixpkgs.nixlore.dev>
In-Reply-To: <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
References: <552624@nixpkgs.nixlore.dev> <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552624#discussion_r3784478043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caelestia-shell/package.nix b/pkgs/by-name/ca/caelestia-shell/package.nix
> @@ -0,0 +1,222 @@
> [...]
> +    ]
> +    ++ cmakeVersionFlags;
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +  inherit version cmakeBuildType;
> +  pname = "caelestia-shell${lib.optionalString debug "-debug"}";

```suggestion
  pname = "caelestia-shell";
```
