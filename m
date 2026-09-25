From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] jellyfin: miscellaneous security fixes from 12.0
Date: Fri, 25 Sep 2026 13:50:54 +0000
Message-ID: <562686.c5833526175@nixpkgs.nixlore.dev>
In-Reply-To: <562686@nixpkgs.nixlore.dev>
References: <562686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562686#issuecomment-5833526175
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellyfin [published](https://github.com/jellyfin/jellyfin/security) new vulns that were addressed in 12.0+, and only the SVG SSRF bug fixed in this PR is listed in their roster. There are two more fixes (one is Critical and allows to delete random files on the server, though it really affects fresh setups that didn't go through the setup wizard) that we need to backport. I'll do it in a few.
