From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/environment.memoryAllocator.provider: Building with scudo is broken
Date: Thu, 11 Dec 2025 17:08:00 +0000
Message-ID: <437368.c3642893756@nixpkgs.nixlore.dev>
In-Reply-To: <437368@nixpkgs.nixlore.dev>
References: <437368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437368#issuecomment-3642893756
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this randomly when tab-completing in shell on a 25.11 machine:
```
Scudo WARNING: found 1 unrecognized flag(s):
    ZeroContents=1
```
Is this somehow related or was @emilazy fix not applied everywhere?
