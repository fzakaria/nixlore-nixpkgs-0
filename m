From: "mikaeladev" <mikaeladev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvibrant: 1.1.0 -> 1.2.0
Date: Sat, 07 Mar 2026 11:04:22 +0000
Message-ID: <497420.r3908588122@nixpkgs.nixlore.dev>
In-Reply-To: <497420@nixpkgs.nixlore.dev>
References: <497420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497420#pullrequestreview-3908588122
X-GitHub-Login: mikaeladev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

there's some breaking changes with the latest driver update so the built binary won't work on systems running drivers pre-v595.

i think the way forward is to build multiple binaries and have the main program be a wrapper which picks the right one (upstream includes a python script for this).
