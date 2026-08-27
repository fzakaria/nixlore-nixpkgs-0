From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siyuan: 3.7.3 -> 3.8.2
Date: Thu, 27 Aug 2026 03:30:04 +0000
Message-ID: <556604.c5434000233@nixpkgs.nixlore.dev>
In-Reply-To: <556604@nixpkgs.nixlore.dev>
References: <556604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556604#issuecomment-5434000233
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

siyuan.passthru.tests.kernel fails as expected — upstream kernel tests require  initialization, system fonts, and other assumptions that do not hold in the Nix sandbox.

The main  build succeeds.
