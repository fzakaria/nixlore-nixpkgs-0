From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: Enable tests
Date: Sat, 24 Jan 2026 20:37:24 +0000
Message-ID: <460060.c3795483176@nixpkgs.nixlore.dev>
In-Reply-To: <460060@nixpkgs.nixlore.dev>
References: <460060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460060#issuecomment-3795483176
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what broke the *-darwin stdenv bootstrap, as the tests fail:
https://hydra.nixos.org/build/320166413/nixlog/2/tail
