From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Tue, 24 Feb 2026 23:45:27 +0000
Message-ID: <487987.c3955373385@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3955373385
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fear that this will initiate bikeshedding, but what do we think of adding basic `passthru` testers that run a few small models of various architectures? vLLM has so many different import paths for different models that it's hard to catch all missing dependencies manually.

It probably isn't a good idea to simply try to download and run models for test purposes, but randomly initializing model weights and running a forward pass would probably be a good test case to have. That said, it should be a separate PR to improve testing. It also would require the target test machines to have hardware to test on, right? That might be an issue.
