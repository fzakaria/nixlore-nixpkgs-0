From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swpui: init at 0.2.0
Date: Fri, 01 May 2026 23:38:21 +0000
Message-ID: <514814.c4362156919@nixpkgs.nixlore.dev>
In-Reply-To: <514814@nixpkgs.nixlore.dev>
References: <514814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514814#issuecomment-4362156919
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How realistic is it that it will be used by other people?

This rule is intentionally vague, so that judgement calls can be made.

> I was getting ready to make the announcement post on my blog and share it to various newsletters. In preparation for this, I ideally would have wanted the program to be available to install from Nixpkgs.

That extra context could potentially factor into the debate. Can you estimate how many potential users your announcement will reach? And do you have any idea what proportion of them would install swpui via Nixpkgs?

My instinct is still that it's better to keep packaging upstream for now, and re-open this PR once swpui gains a userbase (of nix users). But if there's an argument that the project is likely to _launch_ with an initial userbase and having `swpui` already-packaged in Nixpkgs will be valuable to that userbase, I'm open to hearing that argument.

😀
