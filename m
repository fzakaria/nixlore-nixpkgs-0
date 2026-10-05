From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Mon, 05 Oct 2026 19:26:11 +0000
Message-ID: <491344.c6001514698@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-6001514698
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [or would you prefer `meta.problems`?](https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178715916)

Honestly I'm still very unsure when the best time to land this package would be. That's also one of the reasons I haven't been rushing to re-review, as I don't think there is currently any urgency to land this in Nixpkgs.

I still see upstream working on _fundamental_ linux-compatibility issues (and closing linux-support PRs that they do not have capacity to review), so I'm hesitant to include Vortex in Nixpkgs at this stage even with a `longDescription` disclaimer or `meta.problems` notice.

I would assume that upstream will announce "we have experimental linux support" at some point, and that would be a good time for Nixpkgs to start distributing a package. In the meantime I see this PR as an exercise in working out _how_ we'll package it when that time comes.

To answer the `longDescription` vs `meta.problems` question directly: if we land this as-is, without any platform support from upstream, I'd expect `meta.problems`. When upstream announces some degree of support, we could consider downgrading that to a `longDescription` notice.
