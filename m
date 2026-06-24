From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable zblas3 test on i686
Date: Wed, 24 Jun 2026 09:17:25 +0000
Message-ID: <534853.c4787716709@nixpkgs.nixlore.dev>
In-Reply-To: <534853@nixpkgs.nixlore.dev>
References: <534853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534853#issuecomment-4787716709
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backport to 26.05, should it target release- or staging-? Not sure how many packages this will try to rebuild on 26.05.

Edit: in the past backport PRs it used staging. Changed the bp label to staging.
