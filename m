From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-synlig: drop
Date: Fri, 02 Jan 2026 13:50:07 +0000
Message-ID: <473242.c3705362155@nixpkgs.nixlore.dev>
In-Reply-To: <473242@nixpkgs.nixlore.dev>
References: <473242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473242#issuecomment-3705362155
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this package actually broken or simply "unmaintained"? If it still builds, marking is as `broken` is not the right action.

It's broken with newer yosys and is the only reason (after you merged my patch for silice) to not update yosys.

> Also, is there an official statement from upstream stating that development has stopped? Or is your observation just based on the date of the latest commit?

The last commit is from Dec 2024, and I emailed the main commiter: No answer.

> If it is indeed "archived/unmaintained" AND if it does not make any sense to keep it around, then we should properly drop the package. This means removing the files and adding an entry in `pkgs/top-level/aliases.nix`.

I would vote to drop it; if the maintainer steps up again it should be easily ressurected, right?
