From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-vipaccess: fix build
Date: Sat, 11 Oct 2025 22:34:18 +0000
Message-ID: <448410.c3393708077@nixpkgs.nixlore.dev>
In-Reply-To: <448410@nixpkgs.nixlore.dev>
References: <448410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448410#issuecomment-3393708077
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mv vipaccess vipaccess.hidden` needs to be in `preCheck` to build!

This one yes!
Actually, `rm -rf vipaccess` is more common. Not a big deal though.
