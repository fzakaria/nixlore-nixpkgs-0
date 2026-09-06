From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: init at v26.9.6
Date: Sun, 06 Sep 2026 14:20:27 +0000
Message-ID: <558841.rc3944217572@nixpkgs.nixlore.dev>
In-Reply-To: <558841.rc3940922895@nixpkgs.nixlore.dev>
References: <558841@nixpkgs.nixlore.dev> <558841.rc3940922895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558841#discussion_r3944217572
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inkycap/package.nix b/pkgs/by-name/in/inkycap/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +}:
> +
> +let
> +  version = "26.9.2";
> +  src = fetchFromCodeberg {
> +    owner = "InkyCap";
> +    repo = "app";
> +    rev = "v${version}";

Ok, but I will actually wait a few days:

* new release is out already (`v26.9.4`)
* the project now seems to be moving to `https://codefloe.com`, but the main site still points to codeberg. I'll give it a week to be sure this is not something half-done, or worse.

--edit:
author has fixed all links, confirmed codefloe (forgejo based).
Unfortunately the downloader gets the 'checking your browser' page, so I am kinda stuck.
Currently waiting to see if they respond in their forum...

--edit2: done
