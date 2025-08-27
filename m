From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: avoid CI failures on non-github maintainer records
Date: Wed, 27 Aug 2025 06:52:17 +0000
Message-ID: <437407.c3226985708@nixpkgs.nixlore.dev>
In-Reply-To: <437407@nixpkgs.nixlore.dev>
References: <437407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437407#issuecomment-3226985708
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > A well-formed maintainer records requires _either_ an e-mail, a matrix or a GitHub contact. However, the current CI implementation fails to evaluate if there is no GitHub contact, no matter whether the other contacts are present. This can lead to misleading CI messages (e.g. https://github.com/NixOS/nixpkgs/actions/runs/17257678120/job/48972816114?pr=437389) on a perfectly valid PR pointing to perfectly valid maintainer records. Inexperienced contributers might think they did something wrong, and inexperienced reviewers might think the PR is not worth looking at due to the CI failure.

All this extra work for a single active maintainer with 30 commits, doesn't seem to be a good use of a time and worth the extra complexity. How are people supposed to interact with you in a way that's publicly visible? We don't have a mailing list. Also what stops someone from creating an new github account and pretending to be @gm6k (which is not registered)?
