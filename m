From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.duckduckgo-search: drop
Date: Mon, 20 Oct 2025 20:57:26 +0000
Message-ID: <453344.rc2446108234@nixpkgs.nixlore.dev>
In-Reply-To: <453344.patch.c3378bdd05c3@nixpkgs.nixlore.dev>
References: <453344@nixpkgs.nixlore.dev> <453344.patch.c3378bdd05c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453344#discussion_r2446108234
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -238,6 +238,7 @@ mapAliases {
>    doctest-ignore-unicode = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20
>    dogpile_cache = dogpile-cache; # added 2021-10-28
>    dogpile-core = throw "dogpile-core is no longer maintained, use dogpile-cache instead"; # added 2021-11-20
> +  duckduckgo-search = throw "duckduckgo-search was rename to ddgs, use ddgs instead"; # added 2025-10-18

```suggestion
  duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-18
```
