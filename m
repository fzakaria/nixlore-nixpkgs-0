From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Sun, 05 Apr 2026 17:09:08 +0000
Message-ID: <499866.c4189207339@nixpkgs.nixlore.dev>
In-Reply-To: <499866@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866#issuecomment-4189207339
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This is mostly for 25.11. I tried to maintain compatibility with the previous implementation.
> > 
> > 
> > I'd prefer only adding Graylog 6.3 in this PR (which can then be backported) and opening a separate PR to remove EOL Graylog 6.0 and 6.1, which, IMO, should not be backported / removed from stable.
> 
> I agree with this, best to mark it vulnerable.

As having a discussion with @mdaniels5757 & @phaer in the pr I made which I agree. The agreement is to not do it this way, but to have this pr merged only into master as it's:
1. It introduces a backwards-incompatible breaking change to remove 6.0 and 6.1
2. 25.11 will be EOL'ed in less than 3 months and
3. There is no known vulnerabilities, so therefore marking it vulnerable doesn't seem the right mechanism to use. 

Ref: https://github.com/NixOS/nixpkgs/pull/501348#issuecomment-4189138803
