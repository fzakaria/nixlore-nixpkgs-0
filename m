From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Mon, 07 Dec 2026 21:43:20 +0000
Message-ID: <595942.rc4832472819@nixpkgs.nixlore.dev>
In-Reply-To: <595942.rc4832453959@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev> <595942.rc4832453959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#discussion_r4832472819
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -58,6 +58,8 @@
> 
> +- GHC no longer uses the deprecated gold linker. It now uses the platform's default linker.

(Or something similar.) We already use the default linker in many circumstances.
