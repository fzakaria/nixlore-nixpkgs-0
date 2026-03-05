From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.15.1 -> 0.16.0
Date: Thu, 05 Mar 2026 19:30:38 +0000
Message-ID: <490175.c4007237303@nixpkgs.nixlore.dev>
In-Reply-To: <490175@nixpkgs.nixlore.dev>
References: <490175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490175#issuecomment-4007237303
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be incorrect, but I believe that `transformers` 4.x is required for this release of vLLM, and if this commit is merged it will be pointing at 5.x. Please confirm, because this is just coming from my attempts to get vLLM working for ROCm gfx906, so I may be experiencing a different issue.
