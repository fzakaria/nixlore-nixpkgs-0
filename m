From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: add fetcherVersion 5
Date: Mon, 21 Sep 2026 20:10:39 +0000
Message-ID: <565315.rc4065990593@nixpkgs.nixlore.dev>
In-Reply-To: <565315.patch.6692f1219c57@nixpkgs.nixlore.dev>
References: <565315@nixpkgs.nixlore.dev> <565315.patch.6692f1219c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565315#discussion_r4065990593
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -501,6 +501,7 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
>  - 2: [Ensure consistent permissions](https://github.com/NixOS/nixpkgs/pull/422975) (removed in 26.11)
>  - 3: [Build a reproducible tarball](https://github.com/NixOS/nixpkgs/pull/469950)
>  - 4: [Dump SQLite database to an SQL file](https://github.com/NixOS/nixpkgs/pull/522703)
> +- 5: Keep virtual store materializations out of the archived store; `pnpmConfigHook` reconstructs them

You should add a link to this PR here now
