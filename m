From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback_machine_downloader: 2.3.1 -> 2.4.6, use StrawberryMaster fork
Date: Wed, 29 Jul 2026 18:46:39 +0000
Message-ID: <500293.c5122140847@nixpkgs.nixlore.dev>
In-Reply-To: <500293@nixpkgs.nixlore.dev>
References: <500293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500293#issuecomment-5122140847
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No other package repository seem to package this

https://repology.org/project/ruby%3Awayback-machine-downloader/versions
https://repology.org/project/wayback-machine-downloader/versions

As such i would reccomend renaming the package to add the _straw suffix, and add an alias to `pkgs/top-level/aliases.nix` with a warning to users that this is now a fork if they use the old name.
