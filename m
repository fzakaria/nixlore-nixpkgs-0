From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Wed, 20 May 2026 23:55:47 +0000
Message-ID: <519117.c4503591815@nixpkgs.nixlore.dev>
In-Reply-To: <519117@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#issuecomment-4503591815
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in fact a duplicate of #369574, which is complete, but I just don't have enough motivation to find a committer to poke them about it. I cherry-picked `mesonBuildType`/`strictDeps`/`__structuredAttrs` from here which seem nice to have, kinda annoying they are not set by default.
The remaining differences are that my PR has a more lightweight binary wrapper and a split nixos module, which in my personal preference is cleaner.
