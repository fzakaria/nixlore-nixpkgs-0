From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fail2ban: use systemd socket activation
Date: Sat, 22 Aug 2026 05:38:23 +0000
Message-ID: <554816.c5378234868@nixpkgs.nixlore.dev>
In-Reply-To: <554816@nixpkgs.nixlore.dev>
References: <554816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554816#issuecomment-5378234868
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you could prefix the commit touching the nixos module with `nixos/`?

It's not entirely clear what the format for nixos tests are, but it seems like people are using either `nixos/tests/<name>:` or `nixosTests.<name>:`

https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
