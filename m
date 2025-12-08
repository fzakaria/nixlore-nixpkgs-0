From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 18:31:44 +0000
Message-ID: <467688.r3553484283@nixpkgs.nixlore.dev>
In-Reply-To: <467688@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#pullrequestreview-3553484283
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commits look good now, but the `maintainers: add not-a-cow` one has to come first since the package depends on the maintainer entry being present. As it stands checking out to 7386bd069c4bafe52455b5a05220277e3e19be01 and accessing `meta.maintainers` would cause an eval error.

Other than that it should be everything, package builds & runs fine.
