From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/coredump: migrate to RFC 42-style settings
Date: Wed, 06 May 2026 11:58:35 +0000
Message-ID: <497098.c4387681113@nixpkgs.nixlore.dev>
In-Reply-To: <497098@nixpkgs.nixlore.dev>
References: <497098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497098#issuecomment-4387681113
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why `systemd.coredump.settings.Coredump` and not just `systemd.coredump.settings`?

Answering my own question: coredump.conf has only one [section](https://www.man7.org/linux/man-pages/man5/coredump.conf.5.html#OPTIONS) named `Coredump`.
