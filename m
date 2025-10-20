From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual-textarea: 0.15.0 -> 0.16.0, harlequin: 2.1.2 -> 2.2.1
Date: Mon, 20 Oct 2025 21:56:56 +0000
Message-ID: <454002.rc2446224906@nixpkgs.nixlore.dev>
In-Reply-To: <454002.rc2446210813@nixpkgs.nixlore.dev>
References: <454002@nixpkgs.nixlore.dev> <454002.rc2446210813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454002#discussion_r2446224906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
> @@ -4,63 +4,53 @@
> [...]
> -  patches = [
> -    # https://github.com/tconbeer/textual-textarea/issues/296
> -    ./textual-2.0.0.diff
> -  ];
> +  build-system = [ hatchling ];
>  
>    pythonRelaxDeps = [
> -    "textual"

This was getting triggered in `harlequin`'s override. I was able to get rid of it.
