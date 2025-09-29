From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Mon, 29 Sep 2025 17:30:05 +0000
Message-ID: <447043.c3348174715@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3348174715
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is almost working with this : https://forge.onyx.ovh/eymeric/flake/commit/be88475e146a859b6871d60d86d1451656b6140d

However, I  still have an issue creating a vm with the list of available os.
It may be related to this : https://github.com/cockpit-project/cockpit/issues/15381 but adding osinfo-db and libosinfo to my systemPackages did not changed anything.
