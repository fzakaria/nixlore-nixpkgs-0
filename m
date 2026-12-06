From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl_oqs, oqs-provider: drop
Date: Sun, 06 Dec 2026 15:08:37 +0000
Message-ID: <598125.rc4817355972@nixpkgs.nixlore.dev>
In-Reply-To: <598125.patch.da911c8dd0e3@nixpkgs.nixlore.dev>
References: <598125@nixpkgs.nixlore.dev> <598125.patch.da911c8dd0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598125#discussion_r4817355972
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2156,6 +2157,7 @@ mapAliases {
>    openzwave = throw "openzwave was removed because upstream is no longer maintained. Consider using zwave-js-server"; # Added 2026-05-14
>    opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
>    opusTools = warnAlias "'opusTools' has been renamed to 'opus-tools'" opus-tools; # Added 2026-02-12
> +  oqs-provider = throw "'oqs-provider' has been removed together, as mainline OpenSSL 3.5.0+ ships with PQC primitives"; # Added 2026-12-05

"altogether" or "together with ...". Currently this makes no sense.
