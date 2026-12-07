From: "zedseven" <zedseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord: can't display participants cam and screen shares
Date: Mon, 07 Dec 2026 05:03:03 +0000
Message-ID: <597743.c7472336572@nixpkgs.nixlore.dev>
In-Reply-To: <597743@nixpkgs.nixlore.dev>
References: <597743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597743#issuecomment-7472336572
X-GitHub-Login: zedseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sharing - I fixed it in a similar way in my setup (https://github.com/zedseven/nixos-configuration/commit/b88a80223519431b7dbe055ef2827381049f7d14).

Two things to note:
1. I was able to just replace the cached OpenH264 binary with the one from the nixpkgs `openh264` package to avoid needing to maintain the binary download. The version isn't exactly the same, but Discord doesn't seem to mind.
2. I used symbolic links instead of copies, which, in my opinion, makes it clearer that a replacement has taken place.
