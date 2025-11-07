From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tornado: 6.5.1 -> 6.5.2
Date: Fri, 07 Nov 2025 08:04:24 +0000
Message-ID: <459387.c3501190649@nixpkgs.nixlore.dev>
In-Reply-To: <459387@nixpkgs.nixlore.dev>
References: <459387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459387#issuecomment-3501190649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebuild: linux 7378, darwin 5127

I'm again cautious about throwing away too many builds in the progressing `staging-next`.  If targeting `staging`, it wouldn't matter, but that would mean this update getting to master about two weeks later than via `staging-next` currently.

I expect the delay would be just fine in this case, given that Hydra (and hopefully most users) don't encounter the issue?
