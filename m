From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Wed, 11 Nov 2026 14:18:41 +0000
Message-ID: <578494.c6798265941@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#issuecomment-6798265941
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain a bit more why we shouldnn't instead patch each app to query the more standard SSL_CERT_FILE environment variable? Ie. why does this need to be nix-specific.

It was more like a solution for the current state. I think yes, we probable should define some kid of standard, so its not only compatible with nixos but also with homemanager on non-nixos distros or nix-darwin.

I have to research for the reason the `NIX_` version was introduced in the first place.
