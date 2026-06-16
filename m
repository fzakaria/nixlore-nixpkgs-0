From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-initrd: skip activation when init= is not a NixOS system
Date: Tue, 16 Jun 2026 14:35:59 +0000
Message-ID: <532008.c4719937744@nixpkgs.nixlore.dev>
In-Reply-To: <532008@nixpkgs.nixlore.dev>
References: <532008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532008#issuecomment-4719937744
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you extend the test to test both the nixos-init and the current approach?

I extended the tests and found out that some logic in nixos-init and etc-overlay needed to be changed.
