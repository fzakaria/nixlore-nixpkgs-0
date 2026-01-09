From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyphen: Add more languages
Date: Fri, 09 Jan 2026 08:25:55 +0000
Message-ID: <433492.rc2675285334@nixpkgs.nixlore.dev>
In-Reply-To: <433492.patch.3030207ee869@nixpkgs.nixlore.dev>
References: <433492@nixpkgs.nixlore.dev> <433492.patch.3030207ee869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433492#discussion_r2675285334
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
> @@ -115,4 +418,114 @@ rec {
> [...]
> +
> +  zu_ZA = zu-za;
> +  zu-za = mkDictFromLibreofficeGitCustom {
> +    subdir = "zu_ZA";
> +    shortName = "zu-za";
> +    shortDescription = "Zulu";
> +    dictFilePath = "hyph_zu_ZA.dic";
> +    readmeFilePath = "description.xml";

This will install an .xml file as a .txt file in the output - does that make sense?
