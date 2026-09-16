From: "LarsArtmann" <LarsArtmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [UPSTREAM_MERGED_FIX] imapclient 4.0.1: starttls() assigns read-only imaplib.IMAP4.file, crashes on python 3.14
Date: Wed, 16 Sep 2026 05:46:14 +0000
Message-ID: <563652.c5692649412@nixpkgs.nixlore.dev>
In-Reply-To: <563652@nixpkgs.nixlore.dev>
References: <563652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563652#issuecomment-5692649412
X-GitHub-Login: LarsArtmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed the remaining upstream gap at mjs/imapclient#662 — #641 only removed the `open()` override's assignment, `starttls()` at `imapclient.py:387` still sets the property.
