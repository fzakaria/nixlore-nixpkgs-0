From: "half-duplex" <half-duplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Wed, 11 Mar 2026 22:01:10 +0000
Message-ID: <497549.c4042518047@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4042518047
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not put the patch in Nixpkgs

Already spent too much time diagnosing the cause, assumed the maintainer would run with the patch.

> I'd say that ideally "you" should agree on the same fix for both.

My preference would be to patch tdesktop, since my systems have other things that depend on minizip (plasma, wireshark-qt) and nothing depending on minizip-ng. But there's already a patch for the other way, so w/e, backporting that is easier.
