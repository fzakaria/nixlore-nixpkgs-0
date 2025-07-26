From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Sat, 26 Jul 2025 15:06:47 +0000
Message-ID: <428442.r3058245395@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#pullrequestreview-3058245395
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Note: The rollout of 1.86.0 for macOS was paused on July 25, 2025, while we investigate a reported regression.

I'm loathe to merge this while it doesn't build/test for Darwin.

There are also some reports of broken behavior on Linux: https://github.com/tailscale/tailscale/issues/16651
