From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mafft: Fix mafft build by reducing extern symbols - upstream patch
Date: Sat, 28 Mar 2026 10:05:26 +0000
Message-ID: <503981.c4147764364@nixpkgs.nixlore.dev>
In-Reply-To: <503981@nixpkgs.nixlore.dev>
References: <503981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503981#issuecomment-4147764364
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed in the above review. `phylophlan` fails due to `raxml` failing to build.
We'll need this PR or https://github.com/NixOS/nixpkgs/pull/503688 to be merged so we can rebase and confirm that the two PRs fix `phylophlan`.

This has been confirmed offline but not reported here.
