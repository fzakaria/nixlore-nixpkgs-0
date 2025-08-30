From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix meta shadowing
Date: Sat, 30 Aug 2025 20:03:02 +0000
Message-ID: <438707.c3239512953@nixpkgs.nixlore.dev>
In-Reply-To: <438707@nixpkgs.nixlore.dev>
References: <438707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438707#issuecomment-3239512953
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

third times the charm? Did a `grug-far` in that file for `meta` usage and it looks like they are all being merged with `old.meta` now (other than the `buildVimPlugin` usages.
