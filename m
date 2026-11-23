From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: fix nh on 26.05
Date: Mon, 23 Nov 2026 08:58:29 +0000
Message-ID: <592022.c7096065887@nixpkgs.nixlore.dev>
In-Reply-To: <592022@nixpkgs.nixlore.dev>
References: <592022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592022#issuecomment-7096065887
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little confused to why this is necessary. 4.5.0 was not backported to 26.05. The only way you could be running into this is if you're mix and matching packages from both stable and unstable, which is technically not supported and therefore not something we should work around anyway.

Stable users that want a cached 4.5.0 build can use the nh repository directly using flakes or their pinning mechanism of choice: adding this patch with 26.11 less than two weeks away is a bit counterproductive imo.
