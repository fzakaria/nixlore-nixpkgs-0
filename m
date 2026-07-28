From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patchright: disable python metadata check
Date: Tue, 28 Jul 2026 18:00:22 +0000
Message-ID: <545878.c5107847542@nixpkgs.nixlore.dev>
In-Reply-To: <545878@nixpkgs.nixlore.dev>
References: <545878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545878#issuecomment-5107847542
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please package the correct package instead: [#538059 (review)](https://github.com/NixOS/nixpkgs/pull/538059#pullrequestreview-4783521020)

@dotlambda I'm encountering `python3Packages.patchright` failing with
> importlib.metadata.PackageNotFoundError: No package metadata was found for patchright
when built by itself.
