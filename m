From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: v260.2 -> v261
Date: Tue, 23 Jun 2026 11:24:38 +0000
Message-ID: <525195.c4778671025@nixpkgs.nixlore.dev>
In-Reply-To: <525195@nixpkgs.nixlore.dev>
References: <525195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525195#issuecomment-4778671025
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken tests:

- `systemd-user-tmpfiles-rules` is broken because of https://github.com/NixOS/nixpkgs/pull/530382#issuecomment-4777884972
- `systemd-repart-factory-reset`: is broken but a fix is available targeting master: https://github.com/NixOS/nixpkgs/pull/534571. Note that the test is still flakey.
- (Now fixed): `systemd-boot-update`: is broken but a fix is available targeting master: https://github.com/NixOS/nixpkgs/pull/534551

All other tests from `systemd.nixosTests` pass.
