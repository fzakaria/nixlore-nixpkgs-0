From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 17:26:21 +0000
Message-ID: <439634.c3246204101@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246204101
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’d need a permanent override for special cases; we’ve merged large security builds to `master` before. I guess the dismissable blocking review serves this purpose.

Even with an override, I think the gate should be at the 1000 mark, not 500. I don’t think the judgement call involved warrants a blocking comment before that point.
