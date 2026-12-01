From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-space-program: 0.70.0 -> 0.71.0
Date: Tue, 01 Dec 2026 07:31:59 +0000
Message-ID: <595585.c7304169201@nixpkgs.nixlore.dev>
In-Reply-To: <595585@nixpkgs.nixlore.dev>
References: <595585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595585#issuecomment-7304169201
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasonfen Heads up that aarch64-linux is failing on Hydra: https://hydra.nixos.org/build/355844056

> panic: test timed out after 10m0s
> FAIL	github.com/jasonfen/terminal-space-program/internal/sim	600.033s

internal/sim alone takes 580s on x86_64-linux too (https://hydra.nixos.org/build/355844071), so it's right at Go's default 10-minute limit.
