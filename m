From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 11:21:57 +0000
Message-ID: <505237.rc4071034278@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.f167ccccf034@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.f167ccccf034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4071034278
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -67,18 +76,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        "--version-regex=gz-utils${lib.versions.major finalAttrs.version}_([\\d\\.]+)"
> +      ];
> +    };
> +  };
> +
>    meta = {
>      description = "General purpose utility classes and functions for the Gazebo libraries";
>      homepage = "https://gazebosim.org/home";

```suggestion
    downloadPage = "https://github.com/gazebosim/gz-utils";
    homepage = "https://gazebosim.org/home";
```
