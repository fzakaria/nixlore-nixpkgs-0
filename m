From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixosTests.firewall-nftables: fix race condition
Date: Tue, 01 Sep 2026 13:19:02 +0000
Message-ID: <558149.c5494565947@nixpkgs.nixlore.dev>
In-Reply-To: <558149@nixpkgs.nixlore.dev>
References: <558149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558149#issuecomment-5494565947
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Two independent issues in the test caused this:
> > 
> > * Wrong check ordering: [...]
> > * grep -q: [...]
> 
> While reading the git commit I did not understand why you changed the order. Can you also put that info in the commit message please?

Oh yes I missed that part in my commit description. I have added an explanation about that. Hope this makes it more clear now.
