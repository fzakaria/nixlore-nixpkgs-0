From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Wed, 03 Sep 2025 08:44:06 +0000
Message-ID: <439634.c3248267980@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3248267980
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We also have different warning levels in those dismissable reviews: important, warning, error. We could map these to different numbers, if wanted. 500-1000 doesn't need to look the same as 5k+.
> 
> I will defer to [@vcunat](https://github.com/vcunat) here, but my feeling is that many of the non‐kernel PRs in https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%2210.rebuild-linux%3A+501-1000%22+is%3Amerged+base%3Amaster+-base%3Astaging+-base%3Astaging-next were fine to merge; e.g. ImageMagick at 523 Linux builds and 404 Darwin builds doesn’t look so bad, and 512 rebuilds for a WebKit security update seems much better than waiting a couple weeks for `staging`.

Would it potentially make sense to make a difference between linux and darwin rebuilds? Aka 500-1000 darwin rebuilds could potentially have a bigger effect on hydra than the same number of linux rebuilds?
