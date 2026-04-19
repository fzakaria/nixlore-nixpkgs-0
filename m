From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jarl: 0.4.0 -> 0.5.0
Date: Sun, 19 Apr 2026 07:18:36 +0000
Message-ID: <511219.c4275410776@nixpkgs.nixlore.dev>
In-Reply-To: <511219@nixpkgs.nixlore.dev>
References: <511219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511219#issuecomment-4275410776
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can trigger a review by using this: https://github.com/Defelo/nixpkgs-review-gha

You're right, there should be one commit per logical unit (usually per package). Here, you're affecting a single package, so it should be a single commit. I.e. need to force push, which you did, I think.

It won't change anything in the evaluation, because the order of the attribute set doesn't matter. There's a convention on the order among developers, which makes it easier to read and review PR-s. I can't find a link to this though. I usually try to arrange it logically. I.e. sources, patches, buildinputs, checks and meta at the end. I hope that's more or less correct.
