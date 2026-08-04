From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Tue, 04 Aug 2026 09:13:59 +0000
Message-ID: <544193.c5176967877@nixpkgs.nixlore.dev>
In-Reply-To: <544193@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#issuecomment-5176967877
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some ideas how this can be further improved. e.g. I think we can avoid SSH altogether by making `nix-daemon.socket` listen on `vsock` directly. I'll have a look contributing those changes to the `vz` package

I have implemented this once but it's difficult for multiple reasons and did not bring the improvements that i hoped for. Let's chat about this if you're interested.
