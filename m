From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: fix restoring system clock from RTC
Date: Wed, 02 Dec 2026 07:48:21 +0000
Message-ID: <586701.c7338630782@nixpkgs.nixlore.dev>
In-Reply-To: <586701@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701#issuecomment-7338630782
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `chrony` recommends putting the dumpdir under `/run`, not `/var` unless the machine has an interemittent connection.

Hi @savyajha. Thanks for testing. Have you got a source for that?
All I can find on the internet is putting it in /var/lib/chrony, it's what the manpage says.
