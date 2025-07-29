From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.4.0 -> 0.10.0
Date: Tue, 29 Jul 2025 21:08:09 +0000
Message-ID: <428916.rc2241022368@nixpkgs.nixlore.dev>
In-Reply-To: <428916.patch.2dfd443beb8f@nixpkgs.nixlore.dev>
References: <428916@nixpkgs.nixlore.dev> <428916.patch.2dfd443beb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428916#discussion_r2241022368
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -6,37 +6,73 @@
>    pkg-config,
>    openssl,
>    versionCheckHook,
> +  stdenv,
> +  installShellFiles,
> +  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
> +  gitMinimal,
> +  makeBinWrapper,

This should fix the failing workflows.

```suggestion
  makeBinaryWrapper,
```
