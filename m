From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.11.11 -> 12.0
Date: Sat, 12 Sep 2026 05:05:52 +0000
Message-ID: <561130.c5643635406@nixpkgs.nixlore.dev>
In-Reply-To: <561130@nixpkgs.nixlore.dev>
References: <561130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561130#issuecomment-5643635406
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every [GHSA published by the Jellyfin team](https://github.com/jellyfin/jellyfin/security) has been fixed in Jellyfin 10.11.10

This doesn't mean a lot, since their official disclosure policy [explicitly](https://github.com/jellyfin/jellyfin/security#post-disclosure-process) says: `Once a new version of the server is released, we will wait at least 14 days (2 weeks) to publish our GHSA.` I'm personally aware of at least one security issue not patched in 10.11.11 (I reported it). I see another patch that mentions GHSA in the message - while this GHSA is nowhere to be found in their roster. There are a few more patches worth considering. (Will post something on weekend for consideration.)
