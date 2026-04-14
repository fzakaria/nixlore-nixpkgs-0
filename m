From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: backport patch for flaky TestBleveDeleteIssue test from v15
Date: Tue, 14 Apr 2026 14:16:54 +0000
Message-ID: <509969.c4244592132@nixpkgs.nixlore.dev>
In-Reply-To: <509969@nixpkgs.nixlore.dev>
References: <509969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509969#issuecomment-4244592132
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting the fix will give us the certainty that v15 did in fact fix this. And it will start failing to apply loudly when we bump to v15, reducing the chance of this slipping through a review, especially since not every member of the Forgejo team might be on the same page.

But if you prefer simply skipping the test, then I won't block you from doing so.
