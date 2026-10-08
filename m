From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: remove explicit strictDeps from buildRustPackage packages
Date: Thu, 08 Oct 2026 20:18:57 +0000
Message-ID: <571730.rc4223719456@nixpkgs.nixlore.dev>
In-Reply-To: <571730.rc4223691884@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev> <571730.rc4223691884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730#discussion_r4223719456
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -156,7 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
>        buildInputs = [
>          blas # needed here because -lblas is added to RUSTFLAGS
>        ];
> -      strictDeps = true;

Ah, right. I did do the changes manually, but I looped over the by-name path names to generate the commit messages. Do you want me to change the commit message?
