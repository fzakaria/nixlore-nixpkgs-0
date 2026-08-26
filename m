From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Wed, 26 Aug 2026 11:28:52 +0000
Message-ID: <479819.c5424624354@nixpkgs.nixlore.dev>
In-Reply-To: <479819@nixpkgs.nixlore.dev>
References: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-5424624354
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a different problem: when `bruno-cli` was added, I lazily defaulted to `bruno`'s source, because upstream only makes new git tags (or github releases) for bruno, not the CLI.
It also keeps both versions in sync.

https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fby-name%2Fbr%2Fbruno-cli%2Fpackage.nix#L20-L23
