From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vramfs: init at unstable-2025-11-02
Date: Mon, 15 Jun 2026 04:29:56 +0000
Message-ID: <531823.r4494447434@nixpkgs.nixlore.dev>
In-Reply-To: <531823@nixpkgs.nixlore.dev>
References: <531823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531823#pullrequestreview-4494447434
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

Your code LGTM, but your commits are in the wrong order. The commit adding you as maintainer needs to come first, otherwise the package would fail to evaluate.
