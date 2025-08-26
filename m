From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hipchat: drop
Date: Tue, 26 Aug 2025 02:45:26 +0000
Message-ID: <436945.rc2299598198@nixpkgs.nixlore.dev>
In-Reply-To: <436945.patch.7e2177411b4a@nixpkgs.nixlore.dev>
References: <436945@nixpkgs.nixlore.dev> <436945.patch.7e2177411b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436945#discussion_r2299598198
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -666,6 +666,7 @@ mapAliases ({
>    python-language-server = throw "python-language-server is no longer maintained, use the python-lsp-server community fork instead."; # Added 2022-08-03
>    python-Levenshtein = levenshtein;
>    python-pushover = throw "python-pushover has been removed, since it is unmaintained and is broken"; # added 2023-07-03
> +  python-simple-hipchat = throw "'python-simple-hipchat' has been removed becuase it was broken and unmaintained"; # added 2025-08-26

"becuase" -> "because" :(
