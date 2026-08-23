From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: unpack and patch directly in $out
Date: Sun, 23 Aug 2026 14:50:23 +0000
Message-ID: <555081.c5386615981@nixpkgs.nixlore.dev>
In-Reply-To: <555081@nixpkgs.nixlore.dev>
References: <555081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555081#issuecomment-5386615981
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pr makes nixpkgs-patcher 50% faster for my system, 25.3s -> 17.3s
> 
> cc @gepbird

Thanks, just to double check I tried it and got similar results: 22s -> 15s by looking at the nom output of the patched derivation.
