From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.5.11 -> 1.6.5
Date: Sun, 12 Oct 2025 12:56:44 +0000
Message-ID: <448767.c3394355739@nixpkgs.nixlore.dev>
In-Reply-To: <448767@nixpkgs.nixlore.dev>
References: <448767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448767#issuecomment-3394355739
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__noChroot` not fix for this. It just block any user in sandbox mode using this package.

See `https://github.com/NixOS/nixpkgs/issues/415328`. It seems to be a known issue and have nothing to do with this upgrade.
