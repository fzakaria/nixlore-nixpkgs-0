From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debcraft: init at 0.9.2
Date: Sat, 04 Jul 2026 09:57:47 +0000
Message-ID: <534968.rc3522960814@nixpkgs.nixlore.dev>
In-Reply-To: <534968.patch.8b56d4c4c263@nixpkgs.nixlore.dev>
References: <534968@nixpkgs.nixlore.dev> <534968.patch.8b56d4c4c263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534968#discussion_r3522960814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debcraft/package.nix b/pkgs/by-name/de/debcraft/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [
> +    help2man
> +    gnumake
> +    codespell
> +    shellcheck

```suggestion
```
gnumake is part of stdenv and we do not want to run any linters
