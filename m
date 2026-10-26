From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Mon, 26 Oct 2026 16:37:10 +0000
Message-ID: <576986.c6421535773@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6421535773
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we definitely have to patch that behavior out. From https://github.com/NixOS/nixpkgs/issues/576475 (which is the parent issue of the one I linked):
> The best posture would be for nixpkgs to have a single package / certificate list to update.

I still recommend getting this bump _merged_ and you or I or someone else can follow up with a patch to completely remove the embedded cert bundle from this package.
