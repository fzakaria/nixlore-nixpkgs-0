From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vors: 3.1.0 -> 5.0.0
Date: Wed, 13 Aug 2025 09:31:12 +0000
Message-ID: <433161.rc2272707406@nixpkgs.nixlore.dev>
In-Reply-To: <433161.patch.c7922c88d408@nixpkgs.nixlore.dev>
References: <433161@nixpkgs.nixlore.dev> <433161.patch.c7922c88d408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433161#discussion_r2272707406
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
> @@ -36,21 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper

I think `makeWrapper` is not used at all, even in the 3.1.0 Nix expression. Could you please remove it in a separate commit before the version bump update? Also, this is the place to add `installShellFiles`.
