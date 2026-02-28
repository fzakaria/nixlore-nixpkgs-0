From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] mailpit: fix build on aarch64-linux
Date: Sat, 28 Feb 2026 09:53:28 +0000
Message-ID: <495123.c3976765114@nixpkgs.nixlore.dev>
In-Reply-To: <495123@nixpkgs.nixlore.dev>
References: <495123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495123#issuecomment-3976765114
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the nixpkgs review command like so `nixpkgs-review pr 495123 --package mailpit --package mailpit.passthru.tests` which made darwin machines also build the nixos tests. nixos test here is the qemu linux vm test, not just tests in general.

I don't see how I could disable the qemu test for darwin we can just not run it. please tell me if I am missing something here.
