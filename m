From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fava-investor: init at 1.0.1
Date: Thu, 20 Nov 2025 10:32:24 +0000
Message-ID: <461746.rc2545361213@nixpkgs.nixlore.dev>
In-Reply-To: <461746.rc2544280562@nixpkgs.nixlore.dev>
References: <461746@nixpkgs.nixlore.dev> <461746.rc2544280562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461746#discussion_r2545361213
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "redstreet";
> +    repo = "fava_investor";
> +    tag = version;
> +    hash = "sha256-WuXbZcia0n9SoiCSB2SkMUjBHsMOA0gCIf9ZEU9pTPA=";
> +  };
> +
> +  build-system = [
> +    hatchling

Also builds and runs with `setuptool{,-scm}`.

Presumably `hatchling` had it in its transitive closure? 🤷
