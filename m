From: "aaronsox" <aaronsox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xai-sdk: init at 1.11.0
Date: Wed, 18 Feb 2026 03:30:39 +0000
Message-ID: <489510.c3918352801@nixpkgs.nixlore.dev>
In-Reply-To: <489510@nixpkgs.nixlore.dev>
References: <489510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489510#issuecomment-3918352801
X-GitHub-Login: aaronsox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @erooke, Thank you so much for your time, patience, and all the detailed feedback on this PR — I really appreciate it!

I ended up having to re-add `hatch-fancy-pypi-readme` to `build-system` because it’s explicitly listed as a required build dependency in `xai-sdk-1.6.1`’s `pyproject.toml`:

```toml
[build-system]
requires = ["hatchling", "hatch-fancy-pypi-readme"]
build-backend = "hatchling.build"
