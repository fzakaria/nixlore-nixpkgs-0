From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.vllm: 0.14.0 -> 0.15.1
Date: Fri, 20 Feb 2026 11:04:39 +0000
Message-ID: <483505.c3933131523@nixpkgs.nixlore.dev>
In-Reply-To: <483505@nixpkgs.nixlore.dev>
References: <483505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483505#issuecomment-3933131523
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes [CVE-2026-22778](https://github.com/advisories/GHSA-4r2x-xpjr-7cvv) / #488751
> 
> Can one of the maintainers take a look at backporting the security fixes to stable branch which is currently using vLLM 0.11.2?

Easier said than done @LeSuisse, but I think I've identified all the right cherry-picks, takes a while to test each time due to the long compile time, watch this space 💪
