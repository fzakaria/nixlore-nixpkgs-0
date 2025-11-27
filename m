From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-pooldose: 0.7.8 -> 0.8.0
Date: Thu, 27 Nov 2025 18:41:54 +0000
Message-ID: <465523.c3587016993@nixpkgs.nixlore.dev>
In-Reply-To: <465523@nixpkgs.nixlore.dev>
References: <465523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465523#issuecomment-3587016993
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope we didn't accidentally include https://github.com/lmaertin/python-pooldose/tree/main/src/pooldose/values/__pycache__ .

We have e.g. `$out/lib/python3.13/site-packages/pooldose/values/__pycache__/instant_values.cpython-313.pyc` but it has a different hash than the upstream file.
I'll remove them in postPatch anyway just to be sure.
