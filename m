From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm_3: set meta.mainProgram
Date: Wed, 20 May 2026 06:24:59 +0000
Message-ID: <519586.rc3271650923@nixpkgs.nixlore.dev>
In-Reply-To: <519586.rc3270455084@nixpkgs.nixlore.dev>
References: <519586@nixpkgs.nixlore.dev> <519586.rc3270455084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519586#discussion_r3271650923
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectm_3/package.nix b/pkgs/by-name/pr/projectm_3/package.nix
> @@ -64,5 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
>        The open-source project that reimplements the esteemed Winamp Milkdrop by Geiss in a more modern, cross-platform reusable library.
>        Read an audio input and produces mesmerizing visuals, detecting tempo, and rendering advanced equations into a limitless array of user-contributed visualizations.
>      '';
> +    mainProgram = "projectMSDL";

Hmm I guess you are right, it is incorrect to point one or the other as the main program.
