From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keepassxc
Date: Fri, 06 Nov 2026 13:46:35 +0000
Message-ID: <584008.c6686300156@nixpkgs.nixlore.dev>
In-Reply-To: <584008@nixpkgs.nixlore.dev>
References: <584008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584008#issuecomment-6686300156
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My sincere apologies for breaking stable. The culprit is this backport here: https://github.com/NixOS/nixpkgs/pull/583498, which has a logic bug in the `postInstall` phase.

For now, please build KeepassXC with the documentation enabled. Pull Request #584023 will fix this, but it may be a few days until it reaches stable.
