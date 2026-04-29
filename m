From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused let bindings and @args
Date: Wed, 29 Apr 2026 21:43:26 +0000
Message-ID: <514611.rc3164351544@nixpkgs.nixlore.dev>
In-Reply-To: <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
References: <514611@nixpkgs.nixlore.dev> <514611.patch.aaf956a540a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514611#discussion_r3164351544
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
> @@ -70,7 +70,6 @@ pkgs.stdenvNoCC.mkDerivation {
>      let
>        # trying to only add spaces as necessary for optional args
>        # with optStr don't need spaces between nix templating

```suggestion
```
