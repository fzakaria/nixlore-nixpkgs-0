From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.datalad: 1.3.4 -> 1.7.4
Date: Tue, 03 Nov 2026 17:03:04 +0000
Message-ID: <582474.c6610354211@nixpkgs.nixlore.dev>
In-Reply-To: <582474@nixpkgs.nixlore.dev>
References: <582474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582474#issuecomment-6610354211
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Datalad just got bumped to https://github.com/datalad/datalad/releases/tag/1.8.0
> 
> Also I've tried fixing `datalad-next` and failed. It is unlcear to me, why those tests expect the markers. I'm ok with marking it broken for now

Thanks for flagging the update. It's having strange build issues, so I'll bump and fix it in another PR. 

The latest `datalad-next` now depends on the pypi-only `datalad-core` (v0.0.2 IIRC), so I'd like to hold off on packaging the update.
