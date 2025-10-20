From: "Marven11" <Marven11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Mon, 20 Oct 2025 22:46:39 +0000
Message-ID: <450190.c3424003038@nixpkgs.nixlore.dev>
In-Reply-To: <450190@nixpkgs.nixlore.dev>
References: <450190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450190#issuecomment-3424003038
X-GitHub-Login: Marven11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure which exact commit hash you built from, maybe https://github.com/NixOS/nixpkgs/commit/91a8fee3aaf79348aa2dc1552a29fc1b786c5133? If so, a related issue was fixed in https://github.com/NixOS/nixpkgs/pull/448965.

[The file](https://github.com/NixOS/nixpkgs/blob/91a8fee3aaf79348aa2dc1552a29fc1b786c5133/pkgs/development/python-modules/vllm/default.nix) still provides CUTLASS v4.0.0 to FlashMLA. Why would this solve the issue?

> The pynvml deprecation warning stems from PyTorch:

I don't see why this is related, and I think we should provide `nvidia-ml-py` as required. Could you expand more?

I'm on https://github.com/NixOS/nixpkgs/commit/0b4defa2584313f3b781240b29d61f6f9f7e0df3, which has the same broken `.nix` file. I don't see anything that solves this issue, and I'll build it again to prove it.
