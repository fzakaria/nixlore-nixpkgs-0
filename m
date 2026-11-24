From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Tue, 24 Nov 2026 01:47:12 +0000
Message-ID: <584346.rc4674459411@nixpkgs.nixlore.dev>
In-Reply-To: <584346.rc4669461821@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.rc4669461821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4674459411
X-GitHub-Login: ekhh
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

Set to `HYPH_da_DK_README.txt`.
