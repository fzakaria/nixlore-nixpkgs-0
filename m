From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 01:13:33 +0000
Message-ID: <531487.rc3408845778@nixpkgs.nixlore.dev>
In-Reply-To: <531487.r4492255810@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev> <531487.r4492255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#discussion_r3408845778
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
> @@ -43,6 +43,28 @@ let
>  
>        overrides = self: super: {
>          # keep-sorted start block=yes newline_separated=yes
> +        jabber = super.jabber.overrideAttrs (old:

Besides nongnu, `jabber` is also available in nongnu-devel.  Please move this override to `nongnu-common-overrides.nix` file.
