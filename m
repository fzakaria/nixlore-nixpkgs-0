From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mavlink2rest: init at 1.1.1
Date: Mon, 09 Nov 2026 20:22:50 +0000
Message-ID: <583736.rc4517555450@nixpkgs.nixlore.dev>
In-Reply-To: <583736.patch.80dba68f2b3b@nixpkgs.nixlore.dev>
References: <583736@nixpkgs.nixlore.dev> <583736.patch.80dba68f2b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583736#discussion_r4517555450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mavlink2rest/package.nix b/pkgs/by-name/ma/mavlink2rest/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mavlink2rest";
> +  version = "1.1.1";
> +
> +  # Source builds need HTML and JS assets bundled at build time.

I do not see a problem in that, We have helpers for npm, pnpm and yarn and existing patterns for bun
