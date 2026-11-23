From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Mon, 23 Nov 2026 17:30:51 +0000
Message-ID: <584346.rc4669478123@nixpkgs.nixlore.dev>
In-Reply-To: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4669478123
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,586 @@
> [...]
> 
>      # POLISH
> -
>      pl_PL = pl-pl;
> -    pl-pl = mkDictFromLibreofficeGit {
> -      subdir = "pl_PL";
> -      shortName = "pl-pl";
> +    pl-pl = mkDictFromLibreOfficeGit {

The readme detection causes this to have the wrong file? Maybe? The new one doesn't mention hyphenation, the old one does. What a mess upstream. (`README_pl.txt` vs. `README_pl_PL.txt`)
