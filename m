From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mg: switch to troglobit's mg version
Date: Sun, 09 Aug 2026 09:50:08 +0000
Message-ID: <546583.c5230886248@nixpkgs.nixlore.dev>
In-Reply-To: <546583@nixpkgs.nixlore.dev>
References: <546583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546583#issuecomment-5230886248
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether it is a good idea to switch users to a fork silently. It *could* make sense to init this as `mg-troglobit` and add some sort of 
```
mg = lib.warnAlias "`mg` has been replaced by the more maintained fork by troglobit, `mg-troglobit`" mg-troglobit;
```
in `aliases.nix`. More maintained forks can make sense, but migrating users to forks silently always feels slightly wrong to me... But i am also not familiar with the whole ecosystem here, just noting a thought i had randomly while clicking into this PR
