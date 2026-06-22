From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onepassword-sdk: add py.typed for PEP 561 compliance
Date: Mon, 22 Jun 2026 11:12:05 +0000
Message-ID: <526222.c4767653913@nixpkgs.nixlore.dev>
In-Reply-To: <526222@nixpkgs.nixlore.dev>
References: <526222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526222#issuecomment-4767653913
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think that could be acceptable, but it would be better to submit a PR upstream adding the file, and then applying the commit using `postPatch`.
> 
> Agreed, I just have no timeline on when/if they're going to review/merge that PR. Do we have a convention for internal patch release until new beta/version is available upstream with the merged changes?

Yes, this is fairly common. You can use `fetchpatch` while the fix has not made its way to the release we're currently packaging.
