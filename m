From: "Ondra-Zik" <Ondra-Zik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos: Regression: Latest graphical isos don't work on my laptop. Old installations can't update
Date: Sat, 04 Oct 2025 17:57:35 +0000
Message-ID: <448088.c3368447041@nixpkgs.nixlore.dev>
In-Reply-To: <448088@nixpkgs.nixlore.dev>
References: <448088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448088#issuecomment-3368447041
X-GitHub-Login: Ondra-Zik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. Setting `boot.kernelParams = [ "mt7921_common.disable_clc=1" ]; `fixed this for me
