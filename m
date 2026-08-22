From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: replace systemd dependency with systemdMinimal
Date: Sat, 22 Aug 2026 01:44:28 +0000
Message-ID: <555253.c5377172407@nixpkgs.nixlore.dev>
In-Reply-To: <555253@nixpkgs.nixlore.dev>
References: <555253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555253#issuecomment-5377172407
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

irrelevant... the package was _wrong_ and i fixed it... i decreased the closure size... this is a win

but more concretely, to answer your question... it offers some advantage, yes. `finix` users who don't want to recompile a bunch of things, or use the `finix` binary cache benefit from only having `systemdLibs` and `systemdMinimal` is their closure, hopefully avoiding `systemd` entirely. and i mean... there definitely are other `nix` users who want this, i've been asked for/about closure size related to `systemd` on a number of occasions by people who have no interest in `finix` at all :man_shrugging:
