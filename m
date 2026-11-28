From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netexec: refactored code
Date: Sat, 28 Nov 2026 14:30:03 +0000
Message-ID: <509598.rc4727424186@nixpkgs.nixlore.dev>
In-Reply-To: <509598.patch.a725c6a8268f@nixpkgs.nixlore.dev>
References: <509598@nixpkgs.nixlore.dev> <509598.patch.a725c6a8268f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509598#discussion_r4727424186
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
> @@ -101,14 +81,25 @@ python.pkgs.buildPythonApplication (finalAttrs: {
> [...]
>      changelog = "https://github.com/Pennyw0rth/NetExec/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.bsd2;
> -    maintainers = with lib.maintainers; [ vncsb ];
> +    maintainers = with lib.maintainers; [
> +      vncsb
> +      letgamer
> +    ];
>      mainProgram = "nxc";

This should probably also be it's own commit.
