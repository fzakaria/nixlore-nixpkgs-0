From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp-vulkan
Date: Sat, 09 May 2026 14:44:40 +0000
Message-ID: <515815.c4412780516@nixpkgs.nixlore.dev>
In-Reply-To: <515815@nixpkgs.nixlore.dev>
References: <515815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515815#issuecomment-4412780516
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HiroseKoichi I move the build in this pr: https://github.com/ggml-org/llama.cpp/pull/22869 thanks for your suggestions, I didn't notice it until you said so :)

It's quite simple to test PRs that haven't been merged, you just need to install or enter a shell with the package `nixpkgs-review`. If you don't want to install it permanantly you can just do `nix-shell -p nixpkgs-review`

After this is in your PATH you can just do `nixpkgs-review pr 515820` while inside a local nixpkgs repo that you've cloned,  you can also do  `nixpkgs-review pr --post-result 515820` if you have set it up to do so.

You can read up more about this util and how to set this up at: https://github.com/Mic92/nixpkgs-review

I'd appreciate if you can test this on your machine as I think GHA doesn't have enough RAM to build a binary of this size and dependency tree.
