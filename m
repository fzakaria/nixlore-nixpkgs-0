From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 18:42:34 +0000
Message-ID: <480395.c3756340290@nixpkgs.nixlore.dev>
In-Reply-To: <480395@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#issuecomment-3756340290
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I assume there's no way to fetch only history since the base commit?).

Looking at https://github.com/NixOS/nixpkgs/actions/runs/21041282212/job/60503570981?pr=480436#step:3:416 (which timed out while fetching all of Nixpkgs)[^1], this may be worth doing.

[^1]: Caveat: GitHub seems to be struggling a bit atm _anyway_.
