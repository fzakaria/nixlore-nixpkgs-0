From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluux-messenger: fix darwin build
Date: Mon, 14 Sep 2026 19:49:45 +0000
Message-ID: <563288.c5669870144@nixpkgs.nixlore.dev>
In-Reply-To: <563288@nixpkgs.nixlore.dev>
References: <563288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563288#issuecomment-5669870144
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like aarch64-linux has been broken for a while https://hydra.nixos.org/job/nixos/unstable/nixpkgs.fluux-messenger.aarch64-linux

My build on darwin succeeds, but I don't use sandbox=relaxed. Hydra doesn't either, so this isn't a fatal problem. Either way, it can't build at all on darwin without this PR because of the linux-only deps.
