From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Tue, 24 Nov 2026 01:46:40 +0000
Message-ID: <584346.rc4674455828@nixpkgs.nixlore.dev>
In-Reply-To: <584346.rc4669344080@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.rc4669344080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4674455828
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
> @@ -1,666 +1,586 @@
> [...]
> -      readmeFileName = "hyph_lv_LV";
> +    # MARATHI
> +    mr_IN = mr-in;
> +    mr-in = mkDictFromLibreOfficeGit {
> +      shortDescription = "Marathi";
> +      dictFilename = "mr_IN";
> +      # For some reason, this directory contains only the license file.
> +      readmeFilename = "mr_IN/COPYING";

Removed README.
