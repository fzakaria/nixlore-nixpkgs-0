From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: 4.6.1 -> 4.12.0
Date: Thu, 11 Dec 2025 14:37:18 +0000
Message-ID: <443808.rc2610839994@nixpkgs.nixlore.dev>
In-Reply-To: <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
References: <443808@nixpkgs.nixlore.dev> <443808.patch.99cdbb56c7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443808#discussion_r2610839994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
> @@ -10,22 +10,24 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-dJBZw8SzcNS0GGt9el4tiR7gc2DOajuUVfDukwrVPeQ=";
>    };
>  
>    nativeBuildInputs = [
>      installShellFiles
>      tcl
> +    util-linux

But we don't link against it, do we? It is used from PATH.
