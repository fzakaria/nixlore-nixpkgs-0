From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: disable test that fails on Darwin
Date: Mon, 02 Mar 2026 18:33:43 +0000
Message-ID: <494591.c3986146250@nixpkgs.nixlore.dev>
In-Reply-To: <494591@nixpkgs.nixlore.dev>
References: <494591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494591#issuecomment-3986146250
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the package is building fine I think that we should close this PR. If it comes back, we'll need to understand the underlying cause.

It's not building on Hydra: https://hydra.nixos.org/build/322832447 https://hydra.nixos.org/build/322830988

Cause appears to be a version mismatch in libraries, as in https://github.com/huggingface/transformers/issues/42548
