From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updating hyprshade to 4.0.0
Date: Sun, 03 Aug 2025 12:27:00 +0000
Message-ID: <430611.c3148388726@nixpkgs.nixlore.dev>
In-Reply-To: <430611@nixpkgs.nixlore.dev>
References: <430611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430611#issuecomment-3148388726
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you pushed the [fixing sha256 hash](https://github.com/NixOS/nixpkgs/pull/430611/commits/9741f9de716a09d4c7d26758ed46fd0a4b69f602) commit after creating the PR, The `Tested basic functionality of all binary files, usually in ./result/bin/.`, or `Built on platform` were run on the old version, not on the updated version, so you need to redo those.

Please review https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions for our commit conventions such as naming and squashing commits which fix something in the previous commit.
