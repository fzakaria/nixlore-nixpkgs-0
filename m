From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-bin: add withAppleEmojis option
Date: Wed, 20 Aug 2025 00:50:02 +0000
Message-ID: <435132.c3203608605@nixpkgs.nixlore.dev>
In-Reply-To: <435132@nixpkgs.nixlore.dev>
References: <435132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435132#issuecomment-3203608605
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not work; the FOD hashes would change. See #345265.

oh yeah kinda forgot about that, also didn't realize there was prior work here (oops should have checked)

> It would be better to think about deprecating the binary package IMO, as it’s somewhat pointless duplicated effort at this point and e.g. the AArch64 binary source is a bit dubious.

well I guess since this seems like kinda a bad idea (due to having to deal with hash changes and such) and we might deprecate/drop the bin package I'll close this pr
