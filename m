From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: welkin
Date: Thu, 01 Jan 2026 16:20:37 +0000
Message-ID: <475439.c3703868287@nixpkgs.nixlore.dev>
In-Reply-To: <475439@nixpkgs.nixlore.dev>
References: <475439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475439#issuecomment-3703868287
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it was a new package, it wouldn't be accepted: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
> * How realistic is it that it will be used by other people?
  It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
  A good estimate is checking upstream issues and pull requests, or other software repositories.

There's no policy to remove packages that don't fit this, so if you can make it work I'd be happy to review.
I feel like not many people use it, it has been broken for at least 1.5 years and in nixpkgs only one person noticed who considered dropping it.
