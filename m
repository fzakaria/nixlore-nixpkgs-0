From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.torch: build failed
Date: Sun, 17 May 2026 20:32:32 +0000
Message-ID: <520019.c4472429849@nixpkgs.nixlore.dev>
In-Reply-To: <520019@nixpkgs.nixlore.dev>
References: <520019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520019#issuecomment-4472429849
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting.
However, I personally won't be dealing with that for the following reasons.
- Maintaining a fairly working `python3Packages` package set on `master` (for unstable channels) is already a massive amount of work. Nixpkgs maintainers currently does not have the bandwidth to backport fixes and baby sit python packages on stable.
- Having said that, PyTorch is an important package and should be taken care of, but 26.05 will be available in less than 2 weeks. I encourage you to switch to that when it's out, if you don't want to simply use an unstable channel.

Of course, if you are motivated to try and fix it, I'd be more than happy to review a PR.
