From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zlib: CVE-2026-22184
Date: Thu, 15 Jan 2026 13:12:01 +0000
Message-ID: <480358.c3754732117@nixpkgs.nixlore.dev>
In-Reply-To: <480358@nixpkgs.nixlore.dev>
References: <480358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480358#issuecomment-3754732117
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not seems to affect zlib directly, but only a reference program included in the src code which does not even get compiled, so i don't see this affecting us.

From https://github.com/madler/zlib/issues/1142#issuecomment-3729902129
> Anyone else concerned about the "9.3 CVSS Buffer Overflow in zlib" and find themselves here, don't be.
>
 > This is a bug in a reference program demonstrating how to use zlib. This is not a problem in zlib itself.
