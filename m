From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Tue, 27 Oct 2026 11:46:54 +0000
Message-ID: <576413.c6441102358@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#issuecomment-6441102358
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-tested 273e920d (6.0.1) the same way: nordvpn.cli build and nixosTests.nordvpn pass, and on real hardware meshnet, peer ping and fileshare both ways work, /etc/hosts untouched.
really hope this PR also merged and go to stable release
