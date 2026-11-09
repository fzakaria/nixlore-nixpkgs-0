From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: `__structuredAttrs` and split outputs
Date: Mon, 09 Nov 2026 13:17:16 +0000
Message-ID: <581116.rc4513134169@nixpkgs.nixlore.dev>
In-Reply-To: <581116.rc4513091724@nixpkgs.nixlore.dev>
References: <581116@nixpkgs.nixlore.dev> <581116.rc4513091724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581116#discussion_r4513134169
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -128,6 +135,11 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = lib.concatLines [
> +    ''
> +      mkdir -p $doc/share/doc
> +      mv $out/share/keepassxc/docs/ $doc/share/doc/keepassxc

Already fixed by https://github.com/NixOS/nixpkgs/pull/584023
