From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncer: add missing sniffio dependency
Date: Sun, 22 Feb 2026 16:33:19 +0000
Message-ID: <493003.c3941331548@nixpkgs.nixlore.dev>
In-Reply-To: <493003@nixpkgs.nixlore.dev>
References: <493003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493003#issuecomment-3941331548
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this should target `master` instead of `staging-next`
> 
> Weirdly enough, the build doesn't fail on `master`. I wonder why. Should I retarget to `master` anyway?

The dependency is missing on master anyway, so yes, let's fix it there
