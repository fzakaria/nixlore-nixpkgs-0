From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Mon, 06 Jul 2026 16:58:01 +0000
Message-ID: <519073.c4895478968@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4895478968
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MaddyGuthridge: Thanks for the (quick) info! Then I think we should change the package to use QTWEBENGINE_FORCE_USE_GBM=0 by default, since it at least fixes video playback for _some_ people.

Btw, https://github.com/NixOS/nixpkgs/pull/536760 is implemented in such a way that it only sets that variable if it isn't set before, so end users can still override it at runtime. (I.e., if you prefer the epilepsy-inducing visual glitches over the segfault, that is, hehe!)

Also, there's always the option to use jellyfin in a web browser.
