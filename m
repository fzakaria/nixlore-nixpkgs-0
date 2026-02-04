From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] archisteamfarm: rename, move to by-name
Date: Wed, 04 Feb 2026 00:38:04 +0000
Message-ID: <486744.c3844584558@nixpkgs.nixlore.dev>
In-Reply-To: <486744@nixpkgs.nixlore.dev>
References: <486744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486744#issuecomment-3844584558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we backporting the rename? Adding an eval warning sounds like a slightly breaking change.

Because the software talks to online services, so all updates, including breaking ones, need to be backported as it otherwise does not properly function. Excluding the rename would require me to do backports manually for which I do not have the time to allocate.

Also, warnings are just warnings. Nothing happens if you ignore them completely.
