From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 17:26:50 +0000
Message-ID: <528448.rc3364279430@nixpkgs.nixlore.dev>
In-Reply-To: <528448.rc3363737318@nixpkgs.nixlore.dev>
References: <528448@nixpkgs.nixlore.dev> <528448.rc3363737318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364279430
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -86,6 +86,11 @@
>      "ftp://ftp.funet.fi/pub/mirrors/ftp.gnu.org/gnu/"
>    ];
>  
> +  # GNU Alpha releases
> +  gnuAlpha = [

Since we are going to take the `fetchgit` route, this part of the review no longer applies, since we’ll not be adding a new class of mirrors, after all.

I was so happy because I saw how to do it, tho. Still so much to learn, but this ecosystem is starting to click on me.
