From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: don't link `/etc/xdg/` uncoditionally
Date: Tue, 23 Jun 2026 06:50:31 +0000
Message-ID: <530382.c4776516421@nixpkgs.nixlore.dev>
In-Reply-To: <530382@nixpkgs.nixlore.dev>
References: <530382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530382#issuecomment-4776516421
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nixosTests.xfce` and `nixosTests.pantheon`.  Maybe more, but these two are (the only) blockers for `nixos-unstable` channel right now.  Logs e.g.:
  https://hydra.nixos.org/build/331691870/nixlog/29
  https://hydra.nixos.org/build/331690352/nixlog/37
