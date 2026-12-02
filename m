From: "xenicle" <xenicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio6: 6.1.7 -> 6.1.10
Date: Wed, 02 Dec 2026 18:54:26 +0000
Message-ID: <596705.c7355332086@nixpkgs.nixlore.dev>
In-Reply-To: <596705@nixpkgs.nixlore.dev>
References: <596705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596705#issuecomment-7355332086
X-GitHub-Login: xenicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @bfortz @eleinah @michalrus @mrVanDalo for review, as maintainers of bitwig-studio.

The update was done with the package's `passthru.updateScript`, built on x86_64-linux, and `nixpkgs-review` passes (bitwig-studio, 6.1.7 -> 6.1.10). All checks are green except `Bot / run`, which fails with `Labeling #596705 failed` (404 on `workflows/pr.yml/runs`). The same workflow also fails on master's scheduled runs, so it does not seem related to this PR. Because of that, the labels and review requests were not all added automatically.

(Written with the help of an AI coding assistant; I reviewed it before posting.)
