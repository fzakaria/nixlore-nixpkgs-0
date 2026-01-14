From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp2: remove opt-in python2 support
Date: Wed, 14 Jan 2026 13:28:15 +0000
Message-ID: <479956.r3660744745@nixpkgs.nixlore.dev>
In-Reply-To: <479956@nixpkgs.nixlore.dev>
References: <479956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479956#pullrequestreview-3660744745
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good!

Given that it has been broken for 10 months without anyone raising an issue and was superseded by `gimp3`, this sounds reasonable. (In the early release IIRC there were a few issues that kept people on `gimp2`, but I assume this is mostly resolved.)
In the enum34 PR there was one user who relied on this, but the advice was to maintain it outside of nixpkgs (and you provided a diff to get this feature working).

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
