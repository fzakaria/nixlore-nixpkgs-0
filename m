From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: fix build with gcc15
Date: Sun, 12 Oct 2025 09:37:33 +0000
Message-ID: <447797.r3328022984@nixpkgs.nixlore.dev>
In-Reply-To: <447797@nixpkgs.nixlore.dev>
References: <447797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447797#pullrequestreview-3328022984
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Quick test of `dovecot` and `dovecot.override { stdenv = gcc15Stdenv; }`, after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0b4defa2584313f3b781240b29d61f6f9f7e0df3): Both packages are able to deliver Emails via POP3 and via IMAP.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
