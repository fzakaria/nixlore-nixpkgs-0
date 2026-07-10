From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/discourse: discourse-assets-2026.1.4 build fails with "mini_racer_extension.so: undefined symbol: _ZN6icu_788ByteSink15GetAppendBufferEiiPciPi"
Date: Fri, 10 Jul 2026 07:24:51 +0000
Message-ID: <538128.c4932991655@nixpkgs.nixlore.dev>
In-Reply-To: <538128@nixpkgs.nixlore.dev>
References: <538128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538128#issuecomment-4932991655
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect leads to https://github.com/NixOS/nixpkgs/commit/4b965d7e22e3f82c9e9c77dd51bdd70679f0a904 being the/a problematic commit
