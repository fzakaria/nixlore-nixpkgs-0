From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add aliases for packages that have been renamed on unstable
Date: Thu, 02 Apr 2026 19:24:45 +0000
Message-ID: <494418.rc3029911892@nixpkgs.nixlore.dev>
In-Reply-To: <494418.rc3029614441@nixpkgs.nixlore.dev>
References: <494418@nixpkgs.nixlore.dev> <494418.rc3029614441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494418#discussion_r3029911892
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1410,8 +1484,8 @@ mapAliases {
>    rubyPackages_3_2 = throw "rubyPackages_3_2 has been removed, as it will reach end‐of‐life upstream during Nixpkgs 25.11's support cycle"; # Added 2025-10-12
>    rubyPackages_3_5 = rubyPackages_4_0; # Added 2025-12-22
>    rucksack = throw "rucksack was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
> -  runCommandNoCC = warnAlias "'runCommandNoCC' has been renamed to/replaced by 'runCommand'" runCommand; # Converted to warning 2025-10-28
> -  runCommandNoCCLocal = warnAlias "'runCommandNoCCLocal' has been renamed to/replaced by 'runCommandLocal'" runCommandLocal; # Converted to warning 2025-10-28
> +  runCommandNoCC = warnAlias "'runCommandNoCC' has been renamed to/replaced by 'runCommand'" runCommand; # Converted to warning 2025-10-28 # Release only, compatibility alias from 2026-02-26

uh i don't know why i added these additional comments
i scripted the adding of the aliases and apparently missed these
