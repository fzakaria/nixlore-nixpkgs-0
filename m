From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.blockbuster: 1.5.26 -> 1.5.29
Date: Wed, 14 Oct 2026 13:53:26 +0000
Message-ID: <573356.c6169993273@nixpkgs.nixlore.dev>
In-Reply-To: <573356@nixpkgs.nixlore.dev>
References: <573356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573356#issuecomment-6169993273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a commit to remove the one place where blockbuster creates 5k+ rebuilds and is not needed, so next time we can probably merge to master directly.
