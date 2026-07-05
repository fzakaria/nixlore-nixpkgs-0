From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 2.5.0 -> 2.5.1
Date: Sun, 05 Jul 2026 18:08:18 +0000
Message-ID: <538638.c4887083272@nixpkgs.nixlore.dev>
In-Reply-To: <538638@nixpkgs.nixlore.dev>
References: <538638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538638#issuecomment-4887083272
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are many packages that directly depend on numpy, so I'm not sure how could I anticipate such failures in these specific packages. I guess I can note these packages specifically?

Maybe adding important reverse dependencies to `passthru.tests` could help with this? I'm only seeing `sage` in there atm. The PR template has a task item to remind PR authors of running these tests:

> * [ ]  [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
