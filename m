From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: unconditionally add .override
Date: Fri, 24 Oct 2025 22:19:02 +0000
Message-ID: <455362.r3379079087@nixpkgs.nixlore.dev>
In-Reply-To: <455362@nixpkgs.nixlore.dev>
References: <455362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455362#pullrequestreview-3379079087
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> An example of this is `pkgsCross.ghcjs.buildPackages.nixpkgs-openjdk-updater` on staging right now (ff5098e).

Is this still accurate? https://github.com/NixOS/nixpkgs/pull/366593#issuecomment-3445062723 seems to contradict.

Either way, this is just nitpicking the commit wording; the change itself is good regardless of whether it addresses a currently-present issue.

---

LGTM, thanks!

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
