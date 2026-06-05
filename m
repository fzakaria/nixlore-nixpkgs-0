From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: 3.0.20 -> 4.0.2
Date: Fri, 05 Jun 2026 19:42:37 +0000
Message-ID: <527664.c4634913650@nixpkgs.nixlore.dev>
In-Reply-To: <527664@nixpkgs.nixlore.dev>
References: <527664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527664#issuecomment-4634913650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the following packages are broken by libical 4.0:

* [ ] bluez https://github.com/NixOS/nixpkgs/pull/528540
* [ ] cyrus-imapd https://github.com/cyrusimap/cyrus-imapd/issues/5888, https://github.com/cyrusimap/cyrus-imapd/issues/6031
* [ ] obexd
* [ ] openpbs
* [ ] orage https://gitlab.archlinux.org/archlinux/packaging/packages/orage/-/blob/main/libical-4.patch
* [ ] postgresqlPackages.pg-gvm

Maybe it's easier to revert after all and wait a few months.
