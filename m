From: "eccgecko" <eccgecko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 02 Jun 2026 18:28:08 +0000
Message-ID: <446307.c4605839582@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4605839582
X-GitHub-Login: eccgecko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the breaking changes? Normally a backport is also possible for new and updated modules.

Well I have always used the module from this PR on my nixos system from the start, so I am not 100% on that (I am mostly going off what @TornaxO7 said). My assumption was that, due to the complete rewrite, a user who was previously using the nixpkgs module might need to reconfigure their setup to get crowdsec working again / may run into permission issues. I don't know if this module has a migration path from the older version.

If it doesn't introduce breaking changes and doesn't require manual intervention, then sure, I might be able to see a justification for trying for a 26.05 backports merge.

On the other hand, that's what merge windows are for, so a complete rewrite seems to me to not be appropriate for a backports update. But like I said, just my opinion.
