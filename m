From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extractpdfmark: fix build with gettext 0.25
Date: Wed, 16 Jul 2025 23:31:15 +0000
Message-ID: <425806.c3081767821@nixpkgs.nixlore.dev>
In-Reply-To: <425806@nixpkgs.nixlore.dev>
References: <425806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425806#issuecomment-3081767821
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to set `env.NIX_LDFLAGS = "-liconv"` to fix it. Uhhh... I have no idea why. It built fine before.

In any case I don't have a lot of time now, so if anyone wants to open a PR for it, please do.
