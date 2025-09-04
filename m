From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpaw: fix darwin build
Date: Thu, 04 Sep 2025 18:50:07 +0000
Message-ID: <439784.c3255121616@nixpkgs.nixlore.dev>
In-Reply-To: <439784@nixpkgs.nixlore.dev>
References: <439784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439784#issuecomment-3255121616
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ld: unknown option: -rpath=/nix/store/m78pi726x8mgn144lnfj7bsjv20a4437-libxc-6.2.2/lib

Unfortunate! We do not really have a way to test this for people not owning a Mac, don't we?
