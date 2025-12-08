From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 01:48:09 +0000
Message-ID: <467688.r3549825440@nixpkgs.nixlore.dev>
In-Reply-To: <467688@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#pullrequestreview-3549825440
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs! Looks good overall, just a few minor things.

The `add geode-cli` and `change platform to all` commits also need to be squashed into a single `geode-cli: init at 3.7.1`, which should come after the maintainers one - see [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
