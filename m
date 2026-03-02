From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: add dataDir
Date: Mon, 02 Mar 2026 11:35:58 +0000
Message-ID: <492979.c3983834670@nixpkgs.nixlore.dev>
In-Reply-To: <492979@nixpkgs.nixlore.dev>
References: <492979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492979#issuecomment-3983834670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes should be two commits. One to add the maintainer entry, one to make the actual change.

AIUI this is a webfrontend for a torrent client, so not much data beyond auth/settings would accumulate in `/var/lib/flood` anyhow. What is the motivation to move it? Have you thought about creating a bind mount instead?
