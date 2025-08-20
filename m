From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-bin: add withAppleEmojis option
Date: Wed, 20 Aug 2025 00:42:07 +0000
Message-ID: <435132.r3134405024@nixpkgs.nixlore.dev>
In-Reply-To: <435132@nixpkgs.nixlore.dev>
References: <435132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435132#pullrequestreview-3134405024
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not work; the FOD hashes would change. See https://github.com/NixOS/nixpkgs/pull/345265.

It would be better to think about deprecating the binary package IMO, as it’s somewhat pointless duplicated effort at this point and e.g. the AArch64 binary source is a bit dubious.
