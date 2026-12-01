From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.majutsu: 0.6.0-unstable-2026-10-29 -> 0.7.0-unstable-2026-11-17
Date: Tue, 01 Dec 2026 16:43:19 +0000
Message-ID: <593369.c7318102599@nixpkgs.nixlore.dev>
In-Reply-To: <593369@nixpkgs.nixlore.dev>
References: <593369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593369#issuecomment-7318102599
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@panchoh](https://github.com/panchoh), thanks for the test.
> 
Glad to be of service.

> Do you think we should merge this as is? Or should we bump to 0.7.0 for now to support emacs-macport for a bit longer?

Since the current derivation does not add the `compat` package, I think it is going to be flaky at best on emacs-macport, even if we stick to the v0.7.0 tag.

We could merge it as it is now, and get the updated version to the linux users. If we want to switch to tracking releases after, and update the package to add `compat` on Emacs 30.x (emacs-macport in this case), we can do that after the fact, since the difference is just the two commits I mentioned.
