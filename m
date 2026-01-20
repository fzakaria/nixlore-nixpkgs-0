From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {libbladeRF,uhd}: fix darwin-aarch64 builds
Date: Tue, 20 Jan 2026 21:54:27 +0000
Message-ID: <457704.r3414980672@nixpkgs.nixlore.dev>
In-Reply-To: <457704@nixpkgs.nixlore.dev>
References: <457704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457704#pullrequestreview-3414980672
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmeef I just realized I had a stale review here (written below). The [UHD darwin build failure issue](https://github.com/EttusResearch/uhd/issues/881) is pretty active and I just wrote there a message regarding the workaround applied here. I also forgot about this PR while working on #481933 . Since I'm still a bit hesitant as for the `libbladeRF` change, I copied the UHD changes here into #481933 while giving you credit.
