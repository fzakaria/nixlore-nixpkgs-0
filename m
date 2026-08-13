From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 13 Aug 2026 18:20:12 +0000
Message-ID: <551532.c5284709018@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5284709018
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for Stealth I just found that on Linux it is sitll in Beta, and Beta is only available on the proton supported disctributions (Debian, Fedora and Ubuntu. So probably its not out yet. Where it says out in 4.17.1 I think they mean out in Beta on 4.17.1, but it is still not out on stable so we won't be able to get it here just yet.

Also I think proton-vpn-cli and proton-vpn have extra dependencies which I am removing/changing

Update: It might actually be the Rust part of the proton-vpn-api-core which is not included yet in our build for tthe Stealth issue, so I might need to check that out to make that work.
