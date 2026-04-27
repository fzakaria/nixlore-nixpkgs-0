From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider requiring commit signing for committers
Date: Mon, 27 Apr 2026 01:28:47 +0000
Message-ID: <513832.c4323621081@nixpkgs.nixlore.dev>
In-Reply-To: <513832@nixpkgs.nixlore.dev>
References: <513832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513832#issuecomment-4323621081
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we support SSH key fingerprints (not just GPG) for maintainer-list.nix?

I only see GPG mentioned in https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#individual-maintainer-list, which obviously [has its own issues](https://gpg.fail).

(All of my keys there are GPG, but SSH is way more convenient to set up, so I think that is an obvious thing to standardize on especially given the GnuPG issues).
