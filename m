From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Sat, 11 Jul 2026 21:03:28 +0000
Message-ID: <540847.c4948750687@nixpkgs.nixlore.dev>
In-Reply-To: <540847@nixpkgs.nixlore.dev>
References: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-4948750687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try picking https://github.com/NixOS/nixpkgs/pull/526688 on top to see if it makes it work again?

Alternatively we could revert 5f5ba51711a4c520da4e791439e73ac3ae7dc095 for 26.05.
