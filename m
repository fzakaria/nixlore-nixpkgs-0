From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Tue, 04 Aug 2026 09:09:50 +0000
Message-ID: <544193.r4852518448@nixpkgs.nixlore.dev>
In-Reply-To: <544193@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#pullrequestreview-4852518448
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Was able to build both an aarch64 and x86_64 binary with this. Didn't test nested virtualization as I don't have an M3+ device.

I have some ideas how this can be further improved. e.g. I think we can avoid SSH altogether by making `nix-daemon.socket` listen on `vsock` directly. I'll have a look contributing those changes to the `vz` package

Reviewed-by: arianvp <arianvp@users.noreply.github.com>
