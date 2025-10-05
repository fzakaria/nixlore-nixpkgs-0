From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 14:25:04 +0000
Message-ID: <448839.c3369094334@nixpkgs.nixlore.dev>
In-Reply-To: <448839@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#issuecomment-3369094334
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can make that configurable with an option like `coerceToString ? true`.

It could also be a good thing to change the generator to use spaces instead of tabs, which shouldn't be a breaking change.
