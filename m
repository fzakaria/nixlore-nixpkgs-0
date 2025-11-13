From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Thu, 13 Nov 2025 20:22:15 +0000
Message-ID: <460330.c3529571950@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#issuecomment-3529571950
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's just me, but some of the fish tests might be a bit flaky (no pun intended) on master branch

I didn't capture a log but somehow after a few `nixos-rebuild`s the problem went away, making me think there is either something wrong with my setup or the test suite

**EDIT**: Seems it was fixed in #461243 or #461265 and I must have updated my flake input around the time it was merged
