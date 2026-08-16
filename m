From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeSetupHook: use explicit substitution and enable structuredAttrs
Date: Sun, 16 Aug 2026 12:48:55 +0000
Message-ID: <552708.c5307513530@nixpkgs.nixlore.dev>
In-Reply-To: <552708@nixpkgs.nixlore.dev>
References: <552708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552708#issuecomment-5307513530
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I missed that this is a kind-of-duplicate of #548713 .

I too confused this PR with that :).

> I prefer straight up enabling `__structuredAttrs` to move towards having it enabled in nixpkgs globally. I'm also not a fan of the list of variables that are automagically substituted in the previous PR.

I agree. I also prefer the cleaner approach taken here. Please update the release notes as part of the 1st commit.
