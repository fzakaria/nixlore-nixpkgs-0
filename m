From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sun, 09 Aug 2026 15:20:38 +0000
Message-ID: <545516.r4891706271@nixpkgs.nixlore.dev>
In-Reply-To: <545516@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#pullrequestreview-4891706271
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Re-reviewed the rewritten packpath implementation at ecebabf58902. The new transitive loading mechanism works, but these two compatibility regressions are reproducible.
