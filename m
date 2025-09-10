From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Wed, 10 Sep 2025 13:13:01 +0000
Message-ID: <439308.c3274930742@nixpkgs.nixlore.dev>
In-Reply-To: <439308@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#issuecomment-3274930742
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea what’s up with GitHub wanting approval for one workflow? (Not that it’s asking, but why it’s not telling me which one!)

Yeah, it never tells you which one. When that thing appears, you'll have to double check that there is no workflow being *added* in that PR. If there is none, then this is about `.github/workflows/review-dismissed.yml` / `.github/workflows/dismissed-review.yml`. I.e. it only comes up for PRs from "first time" contributors (don't ask me how GitHub defines "first time" here) and only when there was a dismissed review. Entirely harmless and won't change much if accepted or not (except when there's a new workflow introduced in the PR; but that's not the case here).
