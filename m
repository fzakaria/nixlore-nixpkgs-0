From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-drivers: fix udev settings evaluation
Date: Tue, 13 Jan 2026 18:19:06 +0000
Message-ID: <479580.c3745737280@nixpkgs.nixlore.dev>
In-Reply-To: <479580@nixpkgs.nixlore.dev>
References: <479580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479580#issuecomment-3745737280
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you _very, very much_ for catching my mistake!
> 
> I have implemented a similar fix here: [master...j0hax:nixpkgs:tuxedo-attrvalues](https://github.com/NixOS/nixpkgs/compare/master...j0hax:nixpkgs:tuxedo-attrvalues), which do you prefer?

I don't really have a preference, but I think using `lib.optionals` (or in this case, `lib.optional` because it's only one item) is more idiomatic. Updated in favor of using `lib.optional` instead :)
