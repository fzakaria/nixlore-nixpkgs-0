From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-networkd: dependency cycle without resolved
Date: Tue, 11 Aug 2026 09:03:00 +0000
Message-ID: <540008.c5251125585@nixpkgs.nixlore.dev>
In-Reply-To: <540008@nixpkgs.nixlore.dev>
References: <540008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540008#issuecomment-5251125585
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was reported upstream as https://github.com/systemd/systemd/issues/42353 and subsequently fixed by https://github.com/systemd/systemd/pull/42370 which in turn was introduced to *nixpkgs* in #525195.

Running this again on f13ff45afd1bb73e640eaa08a7066dbed07e3238 has no dependency cycles.
