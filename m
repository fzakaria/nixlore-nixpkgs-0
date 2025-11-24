From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Mon, 24 Nov 2025 17:11:38 +0000
Message-ID: <462164.r3501411391@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#pullrequestreview-3501411391
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm against the bash-to-dash conversion, since understanding the difference between the two seems like a bug factory to me. We have so much code in bash, and the difference in startup time in non-performance-sensitive code isn't worth the cost to maintenance.

The rest of the changes look good to me.
