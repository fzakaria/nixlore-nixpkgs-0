From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: skip tests on incompatible kernel versions
Date: Sat, 13 Sep 2025 00:38:14 +0000
Message-ID: <442489.r3219143960@nixpkgs.nixlore.dev>
In-Reply-To: <442489@nixpkgs.nixlore.dev>
References: <442489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442489#pullrequestreview-3219143960
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've gotten feedback on Matrix that we should do _something_ to make this package be cached. I'm requesting changes for the Darwin build.

I think there might be a more targeted fix possible where we add `TestGetList`, `TestIgnoreLocallyBoundPorts`, and `TestPoller` to the list of skipped tests if we're on the bad kernel.
