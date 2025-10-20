From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.primp: drop, python3Packages.ddgs: replace primp with httpx
Date: Mon, 20 Oct 2025 19:59:39 +0000
Message-ID: <453960.rc2445980751@nixpkgs.nixlore.dev>
In-Reply-To: <453960.patch.dcdd4792c2bd@nixpkgs.nixlore.dev>
References: <453960@nixpkgs.nixlore.dev> <453960.patch.dcdd4792c2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453960#discussion_r2445980751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -238,6 +238,7 @@ mapAliases {
>    doctest-ignore-unicode = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20
>    dogpile_cache = dogpile-cache; # added 2021-10-28
>    dogpile-core = throw "dogpile-core is no longer maintained, use dogpile-cache instead"; # added 2021-11-20
> +  duckduckgo-search = ddgs; # added 2025-10-20

I'm sorry but this is nonsense.
https://pypi.org/project/ddgs/ is not duckduckgo-search
