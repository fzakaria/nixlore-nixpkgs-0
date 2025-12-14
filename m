From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] cachix: 1.7.9 -> 1.9.1
Date: Sun, 14 Dec 2025 00:41:15 +0000
Message-ID: <454831.c3649991359@nixpkgs.nixlore.dev>
In-Reply-To: <454831@nixpkgs.nixlore.dev>
References: <454831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454831#issuecomment-3649991359
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd argue that cachix is that, because eventually the CLI will have to work with whatever cachix is running in production.

But, why do they practice semantic versioning at all then? If the policy's just going to be "always latest, everywhere", what is the purpose of anything other than a linear version number? To whom are authors trying to communicate this information if not people needing stable software?

The stable-branch guidelines have long been a sore spot, but the problem is it's extremely hard to make explicit rules that cover all situations - it requires people to use some judgement.
