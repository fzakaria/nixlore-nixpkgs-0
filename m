From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breezy: 3.3.12 -> 3.3.21
Date: Sun, 22 Feb 2026 18:08:52 +0000
Message-ID: <492993.c3941462764@nixpkgs.nixlore.dev>
In-Reply-To: <492993@nixpkgs.nixlore.dev>
References: <492993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492993#issuecomment-3941462764
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `breezy` itself built on Hydra, but not the python 3.14 variant: https://hydra.nixos.org/build/322075517/nixlog/1/tail and this PR fixes that.

Yes, it was the `hydra` package itself failing to build that prompted me to work on this. (breezy is a dependency of hydra.)

Great to hear that this fixes the Python 3.14 build of breezy as well! :)
