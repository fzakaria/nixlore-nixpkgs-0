From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: move back to a compiled build
Date: Fri, 23 Jan 2026 03:17:29 +0000
Message-ID: <479617.c3787959724@nixpkgs.nixlore.dev>
In-Reply-To: <479617@nixpkgs.nixlore.dev>
References: <479617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479617#issuecomment-3787959724
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi @GaetanLepage @graham33 [This PR broke Hydra builds](https://hydra.nixos.org/build/319502923). It installs all dependencies with `bun install`, which seems to be too much for Hydra, so it fails with "Output limit exceeded". So, effectively, there has been no OpenCode in the binary cache since 1.1.14.

How do you think this should be fixed? Would reverting to the previous design of the derivation the best option?
