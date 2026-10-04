From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport staging-26.05] libpng: 1.6.58 -> 1.6.59
Date: Sun, 04 Oct 2026 02:23:49 +0000
Message-ID: <569669.c5975752734@nixpkgs.nixlore.dev>
In-Reply-To: <569669@nixpkgs.nixlore.dev>
References: <569669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569669#issuecomment-5975752734
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SIGH. for some reason github closed this and won't let me reopen it, despite doing a normal rebase? so we'll just try this again.

anyway, eval was dying because of a missing patch on staging-next-26.05. fixed in b23b1bbd47c37da0c92e03213b9e188d779ea6fc.
