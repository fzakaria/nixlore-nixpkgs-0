From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.llama-cpp-python: allow to unvendorize llama-cpp
Date: Fri, 29 Aug 2025 21:08:58 +0000
Message-ID: <436070.c3238280403@nixpkgs.nixlore.dev>
In-Reply-To: <436070@nixpkgs.nixlore.dev>
References: <436070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436070#issuecomment-3238280403
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy please let me know what you think about the direction of this PR. Does it overcomplicate the package? The idea is to allow to bring your own llama.cpp instead of duplicating all possible permutations supported by the parent package into -python derivation.

if it works, i have no objections, i was always under impression that vendored llama-cpp and nixpkgs llama-cpp were usually incompatible, but that probably changed
