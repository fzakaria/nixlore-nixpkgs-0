From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ci/default: adjustments for removal of Nix 2.3
Date: Tue, 12 Aug 2025 10:57:48 +0000
Message-ID: <433053.c3178826810@nixpkgs.nixlore.dev>
In-Reply-To: <433053@nixpkgs.nixlore.dev>
References: <433053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433053#issuecomment-3178826810
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will have to investigate whether that happens elsewhere, too, or just in this PR...

It seems to work fine for automated backports, but it also "failed" in #432854, #432790, maybe more.

That's... bad. The automated backports are where we don't need this job, but there it runs. The manually created backports we need it, but it doesn't...
