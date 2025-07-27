From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: skip test too dependent on go version
Date: Sun, 27 Jul 2025 14:40:48 +0000
Message-ID: <428831.r3059577343@nixpkgs.nixlore.dev>
In-Reply-To: <428831@nixpkgs.nixlore.dev>
References: <428831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428831#pullrequestreview-3059577343
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.

I can see how if OPA updates the test to depend on a metric exposed in n+1 release of go and we're on n the package could be a problem. I'd see it blocking auto updates from the bot, but I wouldn't be against manually disabling it with a comment to switch it back next release if I was updating it by hand.

IMO I'd turn it off completely if it was a regular blocker but I don't think I've really noticed it much.

Is this more to assist with people overriding the go version?
Or maybe it's more beneficial for when backporting updates to the stable branch? This is probably the reason that has me most interested.

It's certainly not a "no", I'd just like to discuss this a tiny bit further before approving it. 🙂
