From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: 5.34.2 -> 5.35.0
Date: Tue, 11 Aug 2026 12:58:36 +0000
Message-ID: <551176.c5253484083@nixpkgs.nixlore.dev>
In-Reply-To: <551176@nixpkgs.nixlore.dev>
References: <551176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551176#issuecomment-5253484083
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless you specify local eval.

When r-ryantm runs nixpkgs-review, it has not choice but to use local eval, since it runs it before it opens the PR. But according to the above attempt that makes no difference.

> the full diff

It contains `qt6Packages.qtforkawesome` & `qt6Packages.qtutilities` in addition to `kdePackages.qtforkawesome` & `kdePackages.qtutilities`, which are respectively equivalent to the former 2 attributes. That addition of 2 brought us from 9 to 11 - just so the PR labels would look incorrect. I guess we need to decide whether we want to include in this count attributes that are equivalent, and/or maybe nixpkgs-review needs to report builds for equivalent attributes too, and ignore the fact they are essentially identical. I slightly tend towards the latter option, what do you think @MattSturgeon ?
