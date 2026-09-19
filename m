From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Sat, 19 Sep 2026 22:28:30 +0000
Message-ID: <512577.c5745770400@nixpkgs.nixlore.dev>
In-Reply-To: <512577@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#issuecomment-5745770400
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With these changes, I think the `systemd-nspawn-configfile` test became kind of trivial. I think you should probably just drop it.

Yeah true. I removed it, but I added a new subtest in the systemd-nspawn.nix test to ensure the renamed options still work as expected.
