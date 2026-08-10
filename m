From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/actions/checkout: bump actions/github-script from 8 to 9
Date: Mon, 10 Aug 2026 10:57:58 +0000
Message-ID: <550501.r4896027718@nixpkgs.nixlore.dev>
In-Reply-To: <550501@nixpkgs.nixlore.dev>
References: <550501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550501#pullrequestreview-4896027718
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If we update 

https://github.com/NixOS/nixpkgs/blob/2a19c0c477fd9ce18d72851bc4d7b08594b26671/.github/dependabot.yml#L4

to `directories` `/` and `/.github/actions/*/*` then dependabot will also find this file.[^1]

`.github/actions` is _technically_ not a standardized directory (even though it is common/best practice), so dependabot doesn't know about it by default.

[^1]: I'm on vacation (home late tomorrow), so not much time online. Otherwise I'd open a PR instead of commenting!

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
