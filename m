From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: make patch unconditional
Date: Mon, 02 Nov 2026 18:12:55 +0000
Message-ID: <581119.c6584684577@nixpkgs.nixlore.dev>
In-Reply-To: <581119@nixpkgs.nixlore.dev>
References: <581119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581119#issuecomment-6584684577
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR on staging-next does not change non-loongarch64 builds. I don't think it needs reverting (and doing so will of course break loongarch64 builds).
