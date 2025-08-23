From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sat, 23 Aug 2025 17:13:19 +0000
Message-ID: <436020.rc2296231463@nixpkgs.nixlore.dev>
In-Reply-To: <436020.patch.a019344338d8@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev> <436020.patch.a019344338d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#discussion_r2296231463
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -247,11 +249,6 @@ mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      makeWrapper
>      pkg-config
> -  ]
> -  ++ lib.optionals (variant == "macport") [
> -    texinfo
> -  ]

Document this seemingly unrelated change in the commit message.
