From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: don't restartIfChanged
Date: Sun, 12 Jul 2026 14:26:36 +0000
Message-ID: <539755.c4951528802@nixpkgs.nixlore.dev>
In-Reply-To: <539755@nixpkgs.nixlore.dev>
References: <539755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539755#issuecomment-4951528802
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it too much to ask to add a regression test for this 😄?

I'd thought about it but no, this is too trivial to test. We already test whether our restartIfChanged generally works, so we can assume that it does. We'd just be testing whether the option is set at that point and that's not a useful test.
