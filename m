From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: require `big-parallel` builder
Date: Wed, 23 Jul 2025 13:45:09 +0000
Message-ID: <427739.c3108625892@nixpkgs.nixlore.dev>
In-Reply-To: <427739@nixpkgs.nixlore.dev>
References: <427739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427739#issuecomment-3108625892
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `iosevka` is designed for use with custom build plans, do we need to build it at all on hydra if `iosevka-bin` exists?

Sensible change, the resource uses described line up with my own experiences (unfortunately).
