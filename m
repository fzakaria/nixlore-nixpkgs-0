From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsc-cyberjack: add udev rules
Date: Sat, 04 Jul 2026 13:52:23 +0000
Message-ID: <538378.r4629692294@nixpkgs.nixlore.dev>
In-Reply-To: <538378@nixpkgs.nixlore.dev>
References: <538378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538378#pullrequestreview-4629692294
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your PR, but if we'd use that list, we also need to include the Debian patches, for example https://salsa.debian.org/debian/pcsc-cyberjack/-/commit/35319745f19096f08fe36337e2f51408c868d428 or https://salsa.debian.org/debian/pcsc-cyberjack/-/commit/6cf281c0f6b315e8840e08014096c5f68303c809.

Adding device IDs for something we don't even support doesn't make sense, so we either add the patches from Debian or even use the Debian version altogether or remove the devices we don't support.
