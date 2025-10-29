From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python-aliases: cleanup and keep sorted
Date: Wed, 29 Oct 2025 11:59:19 +0000
Message-ID: <456439.c3461150018@nixpkgs.nixlore.dev>
In-Reply-To: <456439@nixpkgs.nixlore.dev>
References: <456439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456439#issuecomment-3461150018
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a few other small things to fix and then most importantly added a commit to revert the removal of throws that were not present on 25.05 - similar to how Emily did it in the top-level/aliases PR. These have dates from before June, but have been merged later and not backported, so can't be removed.
