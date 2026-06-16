From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3arena: flag broken with a friendly message when pak0.pk3 is unavailable
Date: Tue, 16 Jun 2026 22:11:39 +0000
Message-ID: <532468.r4510640832@nixpkgs.nixlore.dev>
In-Reply-To: <532468@nixpkgs.nixlore.dev>
References: <532468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532468#pullrequestreview-4510640832
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial review from my phone, so apologies if I missed something important.

Approach SGTM. Thanks for taking the time to implement it!

I wonder if we can avoid `tryEval` by instead checking for the conditions in which `src` would throw?
