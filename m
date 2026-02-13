From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ly-1.3.1
Date: Fri, 13 Feb 2026 00:30:15 +0000
Message-ID: <489922.c3894146717@nixpkgs.nixlore.dev>
In-Reply-To: <489922@nixpkgs.nixlore.dev>
References: <489922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489922#issuecomment-3894146717
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No it wasn't fixed, the build is still failing on my end and I'm on the unstable channel (using flakes).

`nixos-unstable` gets updates a few days later, after some testing for NixOS modules.
You can check status at https://status.nixos.org/

The fix is available on `nixpkgs-unstable` as of now. You can either wait a couple days before it gets merged into nixos-unstable, and till then pin to commit 5bfbbc27f6846ebd3e476a773ca5cadde486c231 (it's before the build broke) or use nixpkgs-unstable channel.
