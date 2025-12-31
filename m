From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: fix broken Generic Synth
Date: Wed, 31 Dec 2025 01:54:52 +0000
Message-ID: <475182.r3620037091@nixpkgs.nixlore.dev>
In-Reply-To: <475182@nixpkgs.nixlore.dev>
References: <475182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475182#pullrequestreview-3620037091
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it seems the [previous PR](https://github.com/NixOS/nixpkgs/pull/466233) that attempted to fix this targeted staging over these rebuilds, so we should probably do the same here

After squashing, see [this section](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) of our contributing guide on how to rebase onto it from master
