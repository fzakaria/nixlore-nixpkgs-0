From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: npm-deps
Date: Thu, 25 Sep 2025 20:53:38 +0000
Message-ID: <446132.c3335908929@nixpkgs.nixlore.dev>
In-Reply-To: <446132@nixpkgs.nixlore.dev>
References: <446132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446132#issuecomment-3335908929
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`npm-deps` here is referring to the dependencies of `vicinae`, which isn't a part of nixpkgs at all. Perhaps you need to update whatever version of vicinae you're using? They have Nix support in their upstream (https://github.com/vicinaehq/vicinae), and any issues with that should likely be reported there (assuming they're still present as of the latest change).
