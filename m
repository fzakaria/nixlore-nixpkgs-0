From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix flaky build
Date: Wed, 17 Dec 2025 23:46:50 +0000
Message-ID: <471830.c3667614973@nixpkgs.nixlore.dev>
In-Reply-To: <471830@nixpkgs.nixlore.dev>
References: <471830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471830#issuecomment-3667614973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't then the package sometimes fail to build on hydra or locally when updating? https://hydra.nixos.org/job/nixos/unstable/nixpkgs.bitwarden-desktop.x86_64-linux/all

I cannot remember that and we only encountered that when updating dart. I think our dart version does no longer match good enough with sass-embedded and we need to use their vendored version instead. A build failure for sass-embedded is also not properly reported in my testing and the login UI than just misses.
