From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpkgconf: 2.5.1 -> 3.0.8, switch to meson; pkgconf-lite: init and use
Date: Fri, 16 Oct 2026 23:05:03 +0000
Message-ID: <567296.c6226336542@nixpkgs.nixlore.dev>
In-Reply-To: <567296@nixpkgs.nixlore.dev>
References: <567296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567296#issuecomment-6226336542
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with regards to darwin: reckenrode says on matrix that if it evals on darwin and can get to the point of building llvm for the first time, this should be fine, as it's only used for some stage 1 packages to break a dependency cycle. that is indeed the case here, so we should be good on the darwin front.

with that + the testing in the description + your approval, let's go ahead and send this. this should hopefully not break anything :p
