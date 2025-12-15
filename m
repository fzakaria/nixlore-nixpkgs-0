From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyutils: use debian source as github source has disappeared
Date: Mon, 15 Dec 2025 01:20:00 +0000
Message-ID: <470874.c3652527840@nixpkgs.nixlore.dev>
In-Reply-To: <470874@nixpkgs.nixlore.dev>
References: <470874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470874#issuecomment-3652527840
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @pancaek for the sleuthing!

> I managed to find a fork-of-a-fork via some github shenanigans that seems to be up to date with the last updated version https://github.com/ghas-results/python-keyutils

The ghas source seems promising, it's up to date if anything and I believe the ghas repos are github controlled.

Pypi seems to also have this packaged and a source available (https://pypi.org/project/keyutils/#files), packaged by what seems to be one of the previous maintainers for this project mibanescu.

EDIT: I also found their repo, but it seems to only have up to version 0.4 https://github.com/mibanescu/python-keyutils
