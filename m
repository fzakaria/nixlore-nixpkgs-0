From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethersync: 0.8.0 -> teamtype: 0.9.0; update editor plugins
Date: Fri, 31 Oct 2025 16:04:44 +0000
Message-ID: <456770.rc2481943383@nixpkgs.nixlore.dev>
In-Reply-To: <456770.patch.c9a798a92686@nixpkgs.nixlore.dev>
References: <456770@nixpkgs.nixlore.dev> <456770.patch.c9a798a92686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456770#discussion_r2481943383
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -530,6 +530,7 @@ mapAliases {
>    eris-go = throw "'eris-go' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
>    eriscmd = throw "'eriscmd' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
>    erlang-ls = throw "'erlang-ls' has been removed as it has been archived upstream. Consider using 'erlang-language-platform' instead"; # Added 2025-10-02
> +  ethersync = throw "'ethersync' has been renamed to 'teamtype'"; # Added 2025-10-31

same here, start with a deprecation rename... it can be removed with a throw later.
