From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: specify optional-dependencies
Date: Wed, 11 Mar 2026 18:10:30 +0000
Message-ID: <498966.c4041145355@nixpkgs.nixlore.dev>
In-Reply-To: <498966@nixpkgs.nixlore.dev>
References: <498966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498966#issuecomment-4041145355
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`torchrl` and `kserve` previously broken; did this possibly break `vllm`? (note `sentencepiece` is [still listed](https://github.com/ggml-org/llama.cpp/blob/master/gguf-py/pyproject.toml#L26) as an "optional" dependency, just not as part of a dependency group)
