From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-yaml: switch to maintained fork
Date: Thu, 11 Sep 2025 16:03:21 +0000
Message-ID: <441864.c3281618605@nixpkgs.nixlore.dev>
In-Reply-To: <441864@nixpkgs.nixlore.dev>
References: <441864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441864#issuecomment-3281618605
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/nixpkgs-ci it seems to be stuck in the [merge queue](https://github.com/NixOS/nixpkgs/queue/master) "Waiting for required checks" due to the following failure: [NixOS/nixpkgs/actions/runs/17648921025](https://github.com/NixOS/nixpkgs/actions/runs/17648921025)

Looks like we may need to explicitly "fail" the `no PR failures` status check, rather than leave it pending indefinitely.

IIRC, the queue will _eventually_ time out and give up waiting. Though I don't recall what we configured the timeout to be.

For now, I'll remove it from the queue. If it is failing the lint checks that probably means the PR needs a rebase and reformat.
