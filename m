From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Wed, 02 Dec 2026 20:47:41 +0000
Message-ID: <585467.rc4775819922@nixpkgs.nixlore.dev>
In-Reply-To: <585467.rc4718654650@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.rc4718654650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4775819922
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -118,7 +118,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        (mkLicense {
> +          shortName = "scowl-au";
> +          fullName = "SCOWL Australian English License (Titze)";
> +          url = "https://github.com/en-wl/wordlist/blob/rel-${finalAttrs.version}/Copyright";
> +        })
> +        advancedCrypticsDictionary
> +        # hunspell dictionaries
> +        bsdMarkModifications

Ah, gotcha. In which case I think this just needs a comment with that link.
