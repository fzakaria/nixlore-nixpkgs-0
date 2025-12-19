From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Fri, 19 Dec 2025 09:42:28 +0000
Message-ID: <463029.c3674319381@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-3674319381
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason why your test cases couldn't be integrated into the NixOS test?

I did PR #471632 . The tests I created specifically for the scenario where the connection is interrupted during switch were very helpful during development, but also quite convoluted and somewhat messy - I'm not sure they're high-quality enough to be part of the main suite.
