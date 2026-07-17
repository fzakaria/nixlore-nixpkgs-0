From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/discourse: discourse-assets-2026.1.4 build fails with "mini_racer_extension.so: undefined symbol: _ZN6icu_788ByteSink15GetAppendBufferEiiPciPi"
Date: Fri, 17 Jul 2026 14:00:17 +0000
Message-ID: <538128.c5004050035@nixpkgs.nixlore.dev>
In-Reply-To: <538128@nixpkgs.nixlore.dev>
References: <538128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538128#issuecomment-5004050035
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to now build the component when using release-26.05, so I think this resolves the issue.
I assume that the next step is to bring this to the nixos-26.05 branch?
