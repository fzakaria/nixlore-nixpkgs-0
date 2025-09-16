From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Tue, 16 Sep 2025 15:59:01 +0000
Message-ID: <443134.r3230685808@nixpkgs.nixlore.dev>
In-Reply-To: <443134@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#pullrequestreview-3230685808
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It'd still be great to see some test coverage for submodule type descriptions showing up correctly in docs, either in `lib/tests/modules.sh` or `lib/tests/misc.nix`. But I guess that's not this PR's job to address, so I won't block on it.

The diff LGTM, my questions are resolved, and CI [runs](https://github.com/NixOS/nixpkgs/actions/runs/17769133461/job/50500255620?pr=443134) the lib tests we _do_ have: so I'm happy.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
