From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Tue, 28 Jul 2026 23:22:32 +0000
Message-ID: <546126.r4802455707@nixpkgs.nixlore.dev>
In-Reply-To: <546126@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#pullrequestreview-4802455707
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the patch fixes the test suite failure, and one can run the new passthru test. I have a few minor comments on splitting the change into separate commits and tightening comments etc. but nothing of huge substance. I still think it's worth addressing at least some vagueness in current version of comments before merge though.

Thanks for the patch.
