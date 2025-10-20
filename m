From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.duckduckgo-search: drop
Date: Mon, 20 Oct 2025 20:57:11 +0000
Message-ID: <453344.rc2446107711@nixpkgs.nixlore.dev>
In-Reply-To: <453344.patch.c3378bdd05c3@nixpkgs.nixlore.dev>
References: <453344@nixpkgs.nixlore.dev> <453344.patch.c3378bdd05c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453344#discussion_r2446107711
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -234,6 +234,10 @@
>  
>  - `nodePackages.rimraf` has been removed, as it is a Javascript library, and packages that want to use it should depend directly on it instead.
>  
> +- `python3Packages.duckduckgo-search` has been updated to v9+ and therefore has be renamed to ddgs.

```suggestion
- `python3Packages.duckduckgo-search` has been updated to v9+ and therefore has been renamed to ddgs.
```
