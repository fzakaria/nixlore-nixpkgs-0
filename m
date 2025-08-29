From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.llama-cpp-python: allow to unvendorize llama-cpp
Date: Fri, 29 Aug 2025 21:01:31 +0000
Message-ID: <436070.c3238266081@nixpkgs.nixlore.dev>
In-Reply-To: <436070@nixpkgs.nixlore.dev>
References: <436070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436070#issuecomment-3238266081
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy please let me know what you think about the direction of this PR. Does it overcomplicate the package? The idea is to allow to bring your own llama.cpp instead of duplicating all possible permutations supported by the parent package into -python derivation.
