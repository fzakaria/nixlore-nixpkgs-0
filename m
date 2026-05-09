From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ploticus: fix build by using C17
Date: Sat, 09 May 2026 13:44:24 +0000
Message-ID: <516789.r4257849585@nixpkgs.nixlore.dev>
In-Reply-To: <516789@nixpkgs.nixlore.dev>
References: <516789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516789#pullrequestreview-4257849585
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
  - Debian [also compiles with `-std=gnu17`](https://salsa.debian.org/debian/ploticus/-/blob/fb4deb1128ef499edef94da7f4f92e68ce6648d4/debian/patches/gcc-15.patch). I agree that we should follow suit here due to the sheer amount of places where GCC 15 stuff would need to be fixed.
- Verified that the package builds (see the nixpkgs-review result above)
- Verified that `ploticus.passthru.tests` builds and that the resulting output image can be opened
- Verified that running a [simple ploticus example script](https://ploticus.sourceforge.net/doc/scripts.html) (first one) generates an image that can be opened

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
