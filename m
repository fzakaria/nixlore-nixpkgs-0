From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Wed, 22 Apr 2026 12:40:20 +0000
Message-ID: <458540.c4296281548@nixpkgs.nixlore.dev>
In-Reply-To: <458540@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#issuecomment-4296281548
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the update scripts, I can see some package drift happening the next go around, e.g. bot opens a PR for libmirage which gets merged, but a vhba PR happens a cycle or two later, which doesn't get merged for another few weeks after that. Is it possible to have one update script at say `cdemu-daemon` that touches multiple separate derivations?

Not sure if it's possible, just to add some context: cdemu packages are not always released together and don't always have the same version numbers. Some apparent intconsistencies may be due to that ...

> Do you like the changes, @bendlas?

:heavy_check_mark:
