From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glab-tui: init at 0.8.4
Date: Fri, 31 Jul 2026 22:11:14 +0000
Message-ID: <547515.c5147896597@nixpkgs.nixlore.dev>
In-Reply-To: <547515@nixpkgs.nixlore.dev>
References: <547515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547515#issuecomment-5147896597
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version [0.8.1](https://github.com/rcieri/glab-tui/releases/tag/v0.8.1) was released recently, mind updating this PR, @tomasriveral?

0.8.1 introduces a regression, a test fails after the removal of a old github workflow. The upstream maintainer has knowledge of this issue (see https://github.com/rcieri/glab-tui/issues/267).

I could patch it to make it work, but I'm gonna wait for a fix. As soon as this is fixed, I'll update the package. In the meantime, either we wait with this PR or merge it a bit outdated.
