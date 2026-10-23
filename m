From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/test-driver: handle QEMU not connecting on initial startup better
Date: Fri, 23 Oct 2026 08:52:25 +0000
Message-ID: <577715.c6361191946@nixpkgs.nixlore.dev>
In-Reply-To: <577715@nixpkgs.nixlore.dev>
References: <577715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577715#issuecomment-6361191946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: We saw multiple times that the openssh nixos got stuck for hours and looked at py-spy to arrive at the conclusion that it is stuck in accept_or_fail.
