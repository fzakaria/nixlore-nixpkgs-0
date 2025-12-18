From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 12:36:20 +0000
Message-ID: <471851.c3670080159@nixpkgs.nixlore.dev>
In-Reply-To: <471851@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#issuecomment-3670080159
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll do x86_64-darwin builds with and without sandbox, to satisfy my curiosity:

- https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/20337059800
- https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/20337053410

But either way, I think we should merge this promptly as it's a correctness fix for a core part of nixpkgs. If any issues are pointed out post-merge they can be dealt with in follow-up PRs.
