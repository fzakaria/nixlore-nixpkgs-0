From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: do not install .bat files, even on WSL
Date: Tue, 09 Dec 2025 09:11:45 +0000
Message-ID: <468779.c3631150582@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779#issuecomment-3631150582
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I reviewed this PR and while I've learned something out of it (the undocumented `COMPOSER_BIN_COMPAT` environment variable!), I would say that this is not needed once #459254 has landed.

Can you please focus on reviewing that PR instead?

Thanks.
