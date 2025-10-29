From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 29 Oct 2025 07:29:26 +0000
Message-ID: <450864.c3460179228@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3460179228
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is also to remove the maintainer by hand from the synced file, so that CI in the "drop the maintainer" PR is happy. Once this is merged, the weekly sync will try to bring back the maintainer, at which point the org owner can clean this up.

(this is a bit annoying, because effectively only org owners can merge the weekly sync that way...)

We might have just hit a serious limitation of treating GitHub as the source of truth...
