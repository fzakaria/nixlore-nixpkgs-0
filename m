From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: protoc-gen-js
Date: Wed, 31 Dec 2025 17:08:44 +0000
Message-ID: <475586.c3702531065@nixpkgs.nixlore.dev>
In-Reply-To: <475586@nixpkgs.nixlore.dev>
References: <475586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475586#issuecomment-3702531065
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I am able to build this on unstable with a fresh (locally built) bazel_7, but not master.

E.g. on top of #475668 cherry-picked to origin/nixos-usntable commit c0b0e0fddf73fd517c3471e546c0df87a42d53f4, it seems to build for me.

But, I get this error hydra ran into on master.
