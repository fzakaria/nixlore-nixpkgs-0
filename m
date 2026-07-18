From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skops: Disable tests throwing a deprecation warning
Date: Sat, 18 Jul 2026 20:40:41 +0000
Message-ID: <542005.c5012845828@nixpkgs.nixlore.dev>
In-Reply-To: <542005@nixpkgs.nixlore.dev>
References: <542005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542005#issuecomment-5012845828
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh, there is a [build failure](https://hydra.nixos.org/build/336830018) which this fixes. I see the warnings are caused by code in the module itself and not just the tests. Are these deprecation failures warnings-turned-into-errors in only in pytest, or would they trigger failures at runtime as well?

They cause errors at test time due to our pytest configuration.

Filed https://github.com/skops-dev/skops/issues/523 and will add.

UPDATE: Done
