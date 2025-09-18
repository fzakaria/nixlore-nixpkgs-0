From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfuck: init at 0.1
Date: Thu, 18 Sep 2025 23:06:09 +0000
Message-ID: <444032.c3309962430@nixpkgs.nixlore.dev>
In-Reply-To: <444032@nixpkgs.nixlore.dev>
References: <444032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444032#issuecomment-3309962430
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this makes sense packaging in Nixpkgs. It is an inactive project (last commit 10 years ago and that looks like trivial changes to an even older project) that isn't available on a platform that is properly part of CI, so we wouldn't see any regressions.

As such, I think this is a candidate for a downstream Nix expression, e.g. as part of the NUR.
