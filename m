From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sat, 31 Oct 2026 23:58:43 +0000
Message-ID: <581583.rc4433757330@nixpkgs.nixlore.dev>
In-Reply-To: <581583.rc4433742843@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.rc4433742843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4433757330
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mucommander/package.nix b/pkgs/by-name/mu/mucommander/package.nix
> @@ -53,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    # last successful hydra build on darwin was in 2024
>      broken = stdenv.hostPlatform.isDarwin;

Whoops, that one's definitely still broken, must have missed a second undo.
