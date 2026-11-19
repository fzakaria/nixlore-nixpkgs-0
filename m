From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: Eval using the current stdenv, not another one
Date: Thu, 19 Nov 2026 04:31:04 +0000
Message-ID: <590079.c6999742895@nixpkgs.nixlore.dev>
In-Reply-To: <590079@nixpkgs.nixlore.dev>
References: <590079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590079#issuecomment-6999742895
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using an llm tp write these comments? It reads very LLMese. This is the proper change for the architecture of the package set. I also have a PR up removing scuba's usage of pkgsStatic. 

If you are welcome to supporting the build environment, then this PR is the way forward rather than slowing down all evals of nixpkgs for every user. A "portable deployment" across distros is not the goal of the base nixpkgs set. Point your users to `pkgsStatic`, that is its intended purpose.
