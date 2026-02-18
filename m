From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyrna: init at v2.26.0
Date: Wed, 18 Feb 2026 16:36:18 +0000
Message-ID: <491786.rc2823303111@nixpkgs.nixlore.dev>
In-Reply-To: <491786.patch.c6741eacf80e@nixpkgs.nixlore.dev>
References: <491786@nixpkgs.nixlore.dev> <491786.patch.c6741eacf80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491786#discussion_r2823303111
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nyrna/package.nix b/pkgs/by-name/ny/nyrna/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-c9rnN057CbSsvBIwmK4y2m1LJGBAUrbS181VDfJbkhQ=";
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  gitHashes = lib.importJSON ./git-hashes.json;
> +
> +  nativeBuildInputs = [

```suggestion
  buildInputs = [
```
