From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libmtp: 1.1.22 -> 1.1.23
Date: Wed, 09 Sep 2026 21:48:29 +0000
Message-ID: <559432.r5160216503@nixpkgs.nixlore.dev>
In-Reply-To: <559432@nixpkgs.nixlore.dev>
References: <559432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559432#pullrequestreview-5160216503
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

To save time I only built 181 out of 252 reverse deps, a few failed due to unrelated issues. gvfs builds ok and the release is only a patch bump
> This release fixes:
    lots of new ids (including lots of Garmins)
    one incorrect ID removed that caused Lenovo Laptop crashes
    other small bugfixes

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
