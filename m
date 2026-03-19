From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/snipe-it: Permission denied: '/run/keys/snipe-it/appkey' when setting up snipe-it
Date: Thu, 19 Mar 2026 23:51:20 +0000
Message-ID: <501276.c4094387002@nixpkgs.nixlore.dev>
In-Reply-To: <501276@nixpkgs.nixlore.dev>
References: <501276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501276#issuecomment-4094387002
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are you permissions for `/run/keys/` and `/run/keys/snipe-it/`? I think the intention behind having a `/run/keys/snipe-it/` is so that you can have 0755 (readable by everyone) on `/run/keys/` and 0700 (rw for owner) on `/run/keys/snipe-it/` that is owned by `snipeit`.

A working example would be great for cases like this. I think the wiki is open for everyone to add something when you get a working example, and is generally where examples like this end up going.
