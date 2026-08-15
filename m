From: "AlephCasara" <AlephCasara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepseek-harness: init at 0.1.0-rc.5
Date: Sat, 15 Aug 2026 00:29:05 +0000
Message-ID: <552467.rc3787967753@nixpkgs.nixlore.dev>
In-Reply-To: <552467.rc3787091313@nixpkgs.nixlore.dev>
References: <552467@nixpkgs.nixlore.dev> <552467.rc3787091313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552467#discussion_r3787967753
X-GitHub-Login: AlephCasara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
> @@ -0,0 +1,582 @@
> [...]
> +  runtimeNode = nodejs-slim_24;
> +  pnpm = pnpm_11.override { nodejs-slim = runtimeNode; };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "deepseek-harness";
> +
> +  # rc.5 is pinned because rc.6 was published without matching public source and lockfile.
> +  version = "0.1.0-rc.5";

Addressed in 45c914d: switched to `0-unstable-2026-08-13` and preserved `versionCheckHook` using `preVersionCheck`.

Thanks!
