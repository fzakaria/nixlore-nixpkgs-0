From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Wed, 19 Aug 2026 14:55:24 +0000
Message-ID: <553786.r4973046341@nixpkgs.nixlore.dev>
In-Reply-To: <553786@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#pullrequestreview-4973046341
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've read through the diff commit by commit, although I skimmed over some of the details. The high level changes seem good, and I'm very excited to see the foundation of a test suite being added to ci/github-script.

I have a couple suggestions for the new npm `scripts` and how we run them from CI, iterating on the earlier feedback.

I'm also uncomfortable considering `'staging-nixos'` as a "type" alongside `'primary'`, `'secondary'`, `'channel'`. To me, it doesn't fit into that set and makes more sense as a "branch".

I'd like to either read over the diff again with fresh eyes, or get a second opinion before merging, due to the aforementioned skim-reading.
