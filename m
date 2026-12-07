From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Mon, 07 Dec 2026 21:49:17 +0000
Message-ID: <595942.rc4832541702@nixpkgs.nixlore.dev>
In-Reply-To: <595942.rc4832453959@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev> <595942.rc4832453959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#discussion_r4832541702
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -58,6 +58,8 @@
> 
> +- GHC no longer uses the deprecated gold linker. It now uses the platform's default linker.

Updated - I said "on certain GNU platforms" as x86_64-linux-musl uses GNU binutils but never used gold.
