From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages.chickenEggs: update
Date: Mon, 01 Sep 2025 09:32:39 +0000
Message-ID: <439007.rc2313419772@nixpkgs.nixlore.dev>
In-Reply-To: <439007.patch.6140cec27fc2@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev> <439007.patch.6140cec27fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007#discussion_r2313419772
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -271,6 +282,7 @@ in
>    sundials = broken;
>    svn-client = broken;
>    tokyocabinet = broken;
> +  vandusen = broken;

This breakage was also fixed with https://github.com/NixOS/nixpkgs/pull/433689 so no need to add it anymore.
