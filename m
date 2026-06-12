From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:49:06 +0000
Message-ID: <530947.c4693333943@nixpkgs.nixlore.dev>
In-Reply-To: <530947@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#issuecomment-4693333943
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this was also copied from `treefmt-nix`-generated config

Q: what was your methodology? I planned to evaluate `treefmtEval.config.settings`[^1] and use that as the basis for the new config (replacing store paths with `lib.getExe`, of course), did you do something similar?

[^1]: to do this I would patch `fmt` with an `inherit treefmtEval` or `inherit (treefmtEval) config`.
