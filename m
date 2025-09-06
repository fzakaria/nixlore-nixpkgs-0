From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.4 -> 30.2
Date: Sat, 06 Sep 2025 16:14:40 +0000
Message-ID: <440245.rc2327824403@nixpkgs.nixlore.dev>
In-Reply-To: <440245.rc2327530256@nixpkgs.nixlore.dev>
References: <440245@nixpkgs.nixlore.dev> <440245.rc2327530256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440245#discussion_r2327824403
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -117,26 +120,11 @@ in
> [...]
> -      (fetchpatch {
> -        url = "https://gitweb.gentoo.org/proj/emacs-patches.git/plain/emacs/29.4/06_all_man.patch?id=f24370de4de0a37304958ec1569d5c50c1745b7f";
> -        hash = "sha256-Vdf6GF5YmGoHTkxiD9mdYH0hgvfovZwrqYN1NQ++U1w=";
> -      })
> -    ];
> -
> -    meta.knownVulnerabilities = [ ];
> +    rev = "ef4f2f150b435b4b391b7560d95161f679a5ee50";

Let me check with the maintainer. Tagged version is 6 month old and judging from the pace of the commits over the last weeks a lot could have happened since then. @jdtsmith See discussion above. Would it make sense to set a new tag on your `emacs-mac` repo? Have been running your fork over the last days and everything runs very smoothly, btw. Awesome.
