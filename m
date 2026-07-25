From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsuae: switch dependency from gtk2 to gtk3
Date: Sat, 25 Jul 2026 00:55:57 +0000
Message-ID: <545070.c5075949730@nixpkgs.nixlore.dev>
In-Reply-To: <545070@nixpkgs.nixlore.dev>
References: <545070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545070#issuecomment-5075949730
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, cleaned it up. I didn't actually check the source code for the repo, I just checked if it compiled and worked if I switched it to GTK3 😅

Actually it doesn't build using only these changes: https://github.com/NixOS/nixpkgs/pull/545070/commits/bce99147d580463e653a76915d48667851a7b67e

This should work however: https://github.com/NixOS/nixpkgs/pull/545453
