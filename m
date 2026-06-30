From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 15:45:16 +0000
Message-ID: <537075.c4845372243@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#issuecomment-4845372243
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Rebuild: linux 53966, darwin 38790
> > 
> > This PR rebuilds most packages, and most packages have rebuilt in the current `staging-next`, so unless this fix is very urgent, this should target `staging`.
> 
> Yeah, but this PR fixes some critical CVEs so I would say that this should be available very soon after the merge.

Is it reasonable to cherry pick the CVE fixing commits, instead of pulling a whole new untagged version with everything that comes with it, like the patch that already was in the package before this update? @l0b0 if you have looked into this?
