From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] picard: backport recent nix package updates
Date: Mon, 17 Aug 2026 09:45:20 +0000
Message-ID: <553517.c5314436634@nixpkgs.nixlore.dev>
In-Reply-To: <553517@nixpkgs.nixlore.dev>
References: <553517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553517#issuecomment-5314436634
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow the [backporting guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests) and cherry-pick with the `-x` flag. This requires changes to the unstable `master` and `staging` branches first, before backporting them.
>
> Occasionally, commits are not cherry-picked at all, for example when updating minor versions of packages which have already advanced to the next major on unstable. These commits can optionally be marked with a `Not-cherry-picked-because: <reason>` footer.

You can still obey a bit more to these requests.
