From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.torch
Date: Sun, 06 Sep 2026 17:09:46 +0000
Message-ID: <560210.c5560811194@nixpkgs.nixlore.dev>
In-Reply-To: <560210@nixpkgs.nixlore.dev>
References: <560210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560210#issuecomment-5560811194
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytorch/pytorch/blob/07bd5cb6a00c0b220d2a144ae4c6d2b914abed35/aten/src/ATen/native/transformers/hip/aotriton_adapter.h#L140-L144 suggests torch should support 0.11b release of `aotrition` which is older than the 0.11.1b release currently packaged, curious.
