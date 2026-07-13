From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 16:08:35 +0000
Message-ID: <541027.r4686331698@nixpkgs.nixlore.dev>
In-Reply-To: <541027@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#pullrequestreview-4686331698
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks. 🚀 

Update and UI part look good, just a preference for `withUI`
The formatting changes and sharing the cache by default I'd like dropped please.
We should have `CacheDirectory = "llama-swap";` though
e.g  if people use llama.cpp with the vulkan backend (a tweak I've made locally but not in nixpkgs yet).

Also a `disableUI` nixos module option would make sense 🙂
