From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Mon, 19 Oct 2026 22:16:36 +0000
Message-ID: <573155.c6278580217@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6278580217
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect some of these failures on other platforms are pre-existing, but there do seem to be some that are currently working on trunk, e.g. `chickenPackages_5.chickenEggs.{math,openssl}`.

It's possible the failures are legit, and they are currently broken, but happen to build.  In that case it might not be a bad idea to leave the failures as future work.  It's hard to say without looking at them in more detail.
