From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Wed, 20 Aug 2025 17:39:44 +0000
Message-ID: <429972.c3207435760@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3207435760
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are other packages that just `rm -f nix-support/propagated-build-inputs`, which really is the right thing to do in any output that doesn't contain static libraries.

`libaio` is a valid reference in propagated build inputs though. We can't just outright delete propagation, or else consumers of `lvm2` will break.
