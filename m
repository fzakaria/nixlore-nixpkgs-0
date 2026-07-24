From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Fri, 24 Jul 2026 18:36:12 +0000
Message-ID: <545265.c5073238892@nixpkgs.nixlore.dev>
In-Reply-To: <545265@nixpkgs.nixlore.dev>
References: <545265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545265#issuecomment-5073238892
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid backport conflicts, I'll manually cherry-pick to https://github.com/NixOS/nixpkgs/pull/544555

EDIT: that won't work, because only one commit per PR can touch ci/pinned.json. We'll have to re-trigger the backport after we resolve the darwin issue and backport each one-at-a-time.
