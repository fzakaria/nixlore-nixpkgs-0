From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcag-lsp: init at 0.5.12
Date: Fri, 17 Apr 2026 01:14:06 +0000
Message-ID: <510740.r4125418975@nixpkgs.nixlore.dev>
In-Reply-To: <510740@nixpkgs.nixlore.dev>
References: <510740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510740#pullrequestreview-4125418975
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! Thanks for packaging this. I've left you two minor comments; otherwise the code seems fine. But I am a bit concerned that this package might not meet the  [requirements for inclusion](https://github.com/NixOS/nixpkgs/tree/master/pkgs/README.md) - specifically, the package should have a reasonably wide userbase, which I'm not seeing upstream. Do you think this could be better suited for the [NUR](https://github.com/nix-community/NUR) for the time being?

Also, for future reference, please do `git commit --amend` and `git push --force` instead of making a new PR for every revision :)
