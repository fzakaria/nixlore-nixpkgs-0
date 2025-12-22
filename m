From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packges.pyairports: drop
Date: Mon, 22 Dec 2025 15:50:26 +0000
Message-ID: <473338.rc2640346909@nixpkgs.nixlore.dev>
In-Reply-To: <473338.rc2640336888@nixpkgs.nixlore.dev>
References: <473338@nixpkgs.nixlore.dev> <473338.rc2640336888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473338#discussion_r2640346909
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -316,13 +315,13 @@ mapAliases {
> [...]
> -  publicsuffix = throw "'publicsuffix' is unmaintained since 2019. The API compatible publicsuffix2 should be used instead."; # Added 2025-12-19
>    push-receiver = throw "push-receiver has been removed since it is unmaintained for 3 years"; # added 2025-05-17
>    pushbullet = throw "'pushbullet' has been renamed to/replaced by 'pushbullet-py'"; # Converted to throw 2025-10-29
>    Pweave = throw "'Pweave' has been renamed to/replaced by 'pweave'"; # Converted to throw 2025-10-29
>    py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
>    py-scrypt = scrypt; # added 2025-08-07
>    py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
> +  pyairplanes = throw "'pyairplanes' has been removed because its source has been pulled"; # converted to throw 2025-12-15

oops, sorry! I know from your previous reviews to do "Added", but made a mistake here
