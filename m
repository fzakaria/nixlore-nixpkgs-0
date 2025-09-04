From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 17:33:48 +0000
Message-ID: <437208.c3254773689@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254773689
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is conceivable that we have a week without kernel updates for some mysterious reason but a bunch of updates related to the test driver. Then we’d still want to use the same workflow. So I‘m not totally convinced that the branch is *fundamentally* about kernel updates, rather than about rebuilding NixOS tests.
