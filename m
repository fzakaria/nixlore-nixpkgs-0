From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Fri, 27 Mar 2026 16:04:37 +0000
Message-ID: <488117.c4143639465@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4143639465
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply.

Regarding llama-swap, it seems like a significant change that might not appeal to every user. Loading new models is slow because of the need to copy them from storage to the GPU. We could potentially create llama-swap as a separate service, perhaps mixing Go and C++.

For users who don't mind the loading latency, Ollama is an option. It works well for AMD cards, though I personally found it too slow for my needs.

My goal with this PR is to keep the changes to the llama-cpp service relatively small. This update specifically adds multiple instance support without altering the core behavior of llama-cpp.

I am happy to discuss this further. Should we post a question on https://discourse.nixos.org to gather more feedback from the community?
