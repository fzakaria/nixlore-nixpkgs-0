From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: crashes at nsPNGEncoder::ConvertHostARGBRow
Date: Fri, 24 Oct 2025 01:45:56 +0000
Message-ID: <454734.c3440349394@nixpkgs.nixlore.dev>
In-Reply-To: <454734@nixpkgs.nixlore.dev>
References: <454734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454734#issuecomment-3440349394
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Happy to see someone from Mozilla side looking at it. Looks like Nix builds produced a lot of reports for your crash database. Sorry! :-|

This is a duplicate of https://github.com/NixOS/nixpkgs/issues/453372

I am an (informal) Darwin maintainer for Firefox here and I'm banging my head on it. I think this started happening once we bumped to 144.

Let's use the other issue to discuss it since it has some more details and was reported earlier.
