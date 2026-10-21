From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Wed, 21 Oct 2026 14:37:32 +0000
Message-ID: <576413.c6318709386@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#issuecomment-6318709386
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @novalkun could you also kindly conduct a manual verification of the PR?

Tested 0656322b on real hardware (NixOS 26.05 + unstable): meshnet comes up, my iOS phone shows as a connected peer, ping by meshnet IP works, fileshare works both ways, and /etc/hosts stays untouched. nordvpn.cli build and nixosTests.nordvpn pass too.
