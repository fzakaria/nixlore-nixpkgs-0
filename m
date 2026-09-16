From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [UPSTREAM_MERGED_FIX] imapclient 4.0.1: starttls() assigns read-only imaplib.IMAP4.file, crashes on python 3.14
Date: Wed, 16 Sep 2026 05:38:25 +0000
Message-ID: <563652.c5692585287@nixpkgs.nixlore.dev>
In-Reply-To: <563652@nixpkgs.nixlore.dev>
References: <563652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563652#issuecomment-5692585287
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patch starttls() to update the 3.14-internal buffer instead: self._imap._file = self._imap.sock.makefile("rb") (guarded or harmless on 3.13, where _file is also the storage attribute), until

We can patch the package, but only if we make an upstream PR first.
Is there an upstream issue?
