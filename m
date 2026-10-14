From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/influxdb: rename default config section: cluster -> coordinator; nixos/tests/influxdb: add timeouts to ensure quick fail
Date: Wed, 14 Oct 2026 07:13:21 +0000
Message-ID: <481350.c6162990494@nixpkgs.nixlore.dev>
In-Reply-To: <481350@nixpkgs.nixlore.dev>
References: <481350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481350#issuecomment-6162990494
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this as is. I've talked to multiple committers about this in the 9 Months this has been open and there currently doesn't seems to really be a better way.

I've confirmed on aarch64-linux that a `nixpkgs-review pr 481350 -a nixosTests.influxdb` is still working.
