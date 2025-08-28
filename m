From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 28 Aug 2025 07:11:16 +0000
Message-ID: <427145.c3232227336@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3232227336
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, though the risk I see here is that it's not just about rebuilds.

AFAIK the haskell-updates workflow doesn't guarantee that they merge as soon as rebuilds are finished and same for `staging-next` though we're trying rather hard to fix within a couple days in there.  There may be haskell* regressions to fix, and maybe the relevant people don't have time at arbitrary moments.  So let's assume they merge into `staging-next` to do the rebuilds &ndash; and then the two groups have to wait for each other to finish their stabilization before merging the combined thing to master.
