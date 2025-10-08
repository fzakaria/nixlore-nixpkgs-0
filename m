From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Wed, 08 Oct 2025 00:09:29 +0000
Message-ID: <442965.c3379108299@nixpkgs.nixlore.dev>
In-Reply-To: <442965@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#issuecomment-3379108299
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale is doing some interesting cross-compiling internally and qemu testing that this has failed to handle because it has nothing to do with our selected go compiler's targetPlatform.

https://github.com/tailscale/tailscale/blob/ad6cf2f8f369ae54652a0808cda872ca558ab429/tstest/archtest/qemu_test.go#L19-L72
