From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Sun, 15 Mar 2026 14:45:56 +0000
Message-ID: <498543.rc2936840461@nixpkgs.nixlore.dev>
In-Reply-To: <498543.patch.791d92c20f93@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev> <498543.patch.791d92c20f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#discussion_r2936840461
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -199,23 +199,34 @@ in
> [...]
> -          }
> -        '';
> -        type = lib.types.submodule {
> -          freeformType = json.type;
> +      settings =
> +        let
> +          crate-version = "0.21.0"; # check https://crates.io/search?q=radicle
> +        in

```suggestion
```
