From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.23 -> 0.0.24
Date: Fri, 15 May 2026 14:09:14 +0000
Message-ID: <520447.rc3248737486@nixpkgs.nixlore.dev>
In-Reply-To: <520447.patch.9221721cea5b@nixpkgs.nixlore.dev>
References: <520447@nixpkgs.nixlore.dev> <520447.patch.9221721cea5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520447#discussion_r3248737486
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -70,23 +71,33 @@ stdenv.mkDerivation (
> [...]
> +        # TODO: App incorrectly reports 0.0.23 still in current release tag
> +        # This updates versioning, remove after next release
> +        name = "prepare-v0.0.24.patch";
> +        url = "https://github.com/pingdotgg/t3code/commit/d1e85c4e8fdef82fbaded9539532b754080419e0.patch";
> +        hash = "sha256-UrTGCQYXQzYwU6iC4LpOW/wX9Tzu1+dxUzO+LRW6LVs=";
> +      })
> +    ];
> +

```suggestion
```
