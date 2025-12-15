From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyutils: use debian source as github source has disappeared
Date: Mon, 15 Dec 2025 00:18:45 +0000
Message-ID: <470874.c3652429887@nixpkgs.nixlore.dev>
In-Reply-To: <470874@nixpkgs.nixlore.dev>
References: <470874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470874#issuecomment-3652429887
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found some info on wayback machine, this is no longer maintained. https://web.archive.org/web/20241206005038/https://github.com/sassoftware/python-keyutils/

I managed to find a fork-of-a-fork via some github shenanigans that seems to be up to date with the last updated version
https://github.com/ghas-results/python-keyutils

which i got by looking through https://github.com/pombreda/python-keyutils, but the ghas-results one actually has tag 0.6

hash of tag from archive.org (https://web.archive.org/web/20201207023214/https://github.com/sassoftware/python-keyutils/releases/tag/0.6) is `dd8d5029ca99c497881b9740fbaf994a4ee66814` according to github

hash of 
https://github.com/ghas-results/python-keyutils/releases/tag/0.6 is `dd8d5029ca99c497881b9740fbaf994a4ee66814`

so these are equivalent sources

EDIT to add: I'm not sure which source is considered more correct here, but i know we generally prefer source repos when possible, so just wanted to add some additional context.
