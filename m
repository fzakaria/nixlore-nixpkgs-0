From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyphen: Add more languages
Date: Sat, 10 Jan 2026 11:59:55 +0000
Message-ID: <433492.rc2678597386@nixpkgs.nixlore.dev>
In-Reply-To: <433492.rc2675285334@nixpkgs.nixlore.dev>
References: <433492@nixpkgs.nixlore.dev> <433492.rc2675285334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433492#discussion_r2678597386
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

I'd say keep it simple and don't include a README here. Better not to, if not all of them have it anyway, than including something that is broken.
