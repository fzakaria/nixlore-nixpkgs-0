From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/desktopManager/weston
Date: Wed, 29 Oct 2025 10:20:14 +0000
Message-ID: <456680.c3460754315@nixpkgs.nixlore.dev>
In-Reply-To: <456680@nixpkgs.nixlore.dev>
References: <456680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456680#issuecomment-3460754315
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you want for tests might be quite different from what a general
purpose Weston module would be.  Here's a test I have that uses Weston:

https://spectrum-os.org/git/spectrum/tree/release/checks/wayland/default.nix

For example, in this test I have no need for a display manager — Weston
just starts immediately as root.
