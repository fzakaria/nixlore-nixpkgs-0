From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Wed, 19 Nov 2025 07:42:50 +0000
Message-ID: <462935.c3551250023@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3551250023
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the other desktops not force that one line to be different if they're the ones enabling it, by just overwriting it in their service configs?

or maybe there's a way to make the package decoratively check the desktop it was enabled through (I am unsure if this is possible)?
