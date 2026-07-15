From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: 2.26.19.17 -> 2.26.28.15
Date: Wed, 15 Jul 2026 14:34:49 +0000
Message-ID: <541906.c4981790555@nixpkgs.nixlore.dev>
In-Reply-To: <541906@nixpkgs.nixlore.dev>
References: <541906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541906#issuecomment-4981790555
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey there, after I got the notification yesterday and just now I ran `nix flake update --flake ~/Config/nix` and `sudo time darwin-rebuild switch --flake ~/Config/nix#main` and it for example updated Firefox, but WhatsApp is still in the old version `Version 26.19.17 (968553180)` and is not usable. I am not sure what the problem could be. Thank you for your effort! Edit: I ran on `aarch64-darwin`.

Yes, because the commit hasn't been merged.

If you'd like to test this PR, you can do:
```
nix run github:notklea/nixpkgs/541836/whatsapp-for-mac#whatsapp-for-mac
```
