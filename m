From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 20:32:56 +0000
Message-ID: <439634.c3246705888@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246705888
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We’d need a permanent override for special cases; we’ve merged large security builds to `master` before. I guess the dismissable blocking review serves this purpose.

Yes, that's why it's my preference. Unlike a CI failure, it allows for a human to be in the loop, while still automating significant toil. And it makes suspicious look suspicious: dismissing a rebuild count :x: very much needs a reason.
 
> Even with an override, I think the gate should be at the 1000 mark, not 500. I don’t think the judgement call involved warrants a blocking comment before that point.

[Let's update it](https://github.com/NixOS/nixpkgs/pull/439708) in `CONTRIBUTING.md`, then.

> This is something already on my agenda.

Love to hear that. What's there is already quite powerful and this will make it even more so.
