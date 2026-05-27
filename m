From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: move icon to spec-compliant location, cleanup
Date: Wed, 27 May 2026 08:37:46 +0000
Message-ID: <524163.c4552878958@nixpkgs.nixlore.dev>
In-Reply-To: <524163@nixpkgs.nixlore.dev>
References: <524163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524163#issuecomment-4552878958
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion the "random cleanup" of removing `copyDesktopItems` overlaps with "move things to correct locations",  while the remainder is just fixing metadata which should happen preferably in the same commit as other drv fixes, if not done treewide.

I will not die on this hill though. If there are more voices against the squash, I am happy to merge as is.
