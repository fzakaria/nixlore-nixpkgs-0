From: "hello-smile6" <hello-smile6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix UMask for systemd units
Date: Thu, 26 Nov 2026 13:07:11 +0000
Message-ID: <593572.c7192900855@nixpkgs.nixlore.dev>
In-Reply-To: <593572@nixpkgs.nixlore.dev>
References: <593572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593572#issuecomment-7192900855
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e3be0610f6c1b2c223f965f61f253d2b9f395a36/nixos/modules/services/web-servers/nginx/default.nix#L1675
Technically out of scope, but for lines like this, would it perhaps be useful to have a helper function in lib that allows bit-level combination of multiple strings and outputs the result as a string in `outPath`? Sorry if this is rude to suggest, I am not aware of any relevant policies for modifying lib
