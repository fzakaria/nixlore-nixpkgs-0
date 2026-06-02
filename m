From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.mozc: fix mozc_emacs_helper path
Date: Tue, 02 Jun 2026 06:22:23 +0000
Message-ID: <526967.c4599306113@nixpkgs.nixlore.dev>
In-Reply-To: <526967@nixpkgs.nixlore.dev>
References: <526967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526967#issuecomment-4599306113
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin 

> Do you want to backport it to NixOS 26.05? If so, add a backport label.

I don't think it's absolutely necessary.
While the path certainly should be correct,
by making some minor adjustments to the settings on my end,
I am able to get the Japanese input to work.
