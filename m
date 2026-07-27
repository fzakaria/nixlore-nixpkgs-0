From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Mon, 27 Jul 2026 07:47:11 +0000
Message-ID: <540847.c5088667036@nixpkgs.nixlore.dev>
In-Reply-To: <540847@nixpkgs.nixlore.dev>
References: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-5088667036
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Definitely seems to be a fontconfig issue. Using `firefox-bin` is a temporary fix.

Same here after updating `nixos-26.05` to https://github.com/NixOS/nixpkgs/commit/f7a2e428f5d71c47a5a938a3c5ad7138bb291093, fonts are completely broken.

Using firefox from `nixos-unstable` fixes the issue (and original one too still).

Edit: https://github.com/NixOS/nixpkgs/issues/546204
