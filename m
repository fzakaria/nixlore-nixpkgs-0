From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Fri, 25 Jul 2025 02:46:41 +0000
Message-ID: <427724.c3116201652@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3116201652
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that what this is measuring is the GC falling over if you eval too much stuff in one process, right? So what you're actually measuring here is memory pressure (and boehmgc sucking), probably. Nevertheless this is deeply interesting data, thank you for measuring it!
