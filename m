From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: init at 140.11.0esr-bb23
Date: Sun, 14 Jun 2026 19:39:11 +0000
Message-ID: <528210.c4702836314@nixpkgs.nixlore.dev>
In-Reply-To: <528210@nixpkgs.nixlore.dev>
References: <528210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528210#issuecomment-4702836314
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package was removed due to security concerns. They have not been addressed.

It would've been helpful to state that more clearly when closing, I probably would've taken a different tone in my comment; if I commented at all... My initial read was that this PR _was_ addressing the concerns by re-initing at an up-to-date version, with the intention of actively maintaining the package.

Having read through https://github.com/NixOS/nixpkgs/pull/351205 I do agree that we should not merge this package (via this PR or any other) until we have a clear plan to keep it actively maintained.

I still feel like closing the PR was premature, without having had the discussion we're now almost-kinda having. That's not to say I'm against closing if someone authoritative makes a call (security team, nixpkgs-core, etc) or if the discussion runs its course and we decide it can't be safely maintained currently.
