From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pycookiecheat: add optional dependencies
Date: Mon, 10 Nov 2025 15:08:18 +0000
Message-ID: <459709.c3512267702@nixpkgs.nixlore.dev>
In-Reply-To: <459709@nixpkgs.nixlore.dev>
References: <459709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459709#issuecomment-3512267702
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie Thanks for your support! 

Yes, I am using NixOS and I solved utf-8 decode error by only adding pygobject3 package. And I think that, as a python project, we should only include python dependencies in `pyproject.toml` (with its PyPI name, for example, `pygobject`), while the `libsecret-1-dev` is not a python package. I do not use Debian series distribution, maybe you can ignore it or keep it in the `README`?

By the way, giving this optional dependency a more descriptive name like “alternative-keyrings” may be better.
