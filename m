From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symphony: fix changelog url
Date: Fri, 01 May 2026 15:16:45 +0000
Message-ID: <515344.rc3173754286@nixpkgs.nixlore.dev>
In-Reply-To: <515344.patch.b439fd07ab02@nixpkgs.nixlore.dev>
References: <515344@nixpkgs.nixlore.dev> <515344.patch.b439fd07ab02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515344#discussion_r3173754286
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symphony/package.nix b/pkgs/by-name/sy/symphony/package.nix
> @@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Open-source solver, callable library, and development framework for mixed-integer linear programs (MILPs)";
>      homepage = "https://www.coin-or.org/SYMPHONY/index.htm";
> -    changelog = "https://github.com/coin-or/SYMPHONY/blob/${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/coin-or/SYMPHONY/blob/releases/${finalAttrs.version}/CHANGELOG.md";

Changelog entry for `5.7.3` is missing from upstream. Are they aware of this?

https://github.com/user-attachments/assets/9e340466-2ee2-411a-9402-02b9e5d25996
