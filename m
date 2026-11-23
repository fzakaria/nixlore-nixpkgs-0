From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Mon, 23 Nov 2026 17:29:37 +0000
Message-ID: <584346.rc4669461821@nixpkgs.nixlore.dev>
In-Reply-To: <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.patch.e5ef995155b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4669461821
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,586 @@
> [...]
> 
>      # DANISH
> -
>      da_DK = da-dk;
> -    da-dk = mkDictFromLibreofficeGitCustom {
> -      subdir = "da_DK";
> -      shortName = "da-dk";
> +    da-dk = mkDictFromLibreOfficeGit {

The readme auto-detect causes this to use the wrong README file (`HYPH_da_DK_README.txt` vs. `README_da_DK.txt`)
