From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.onetbb
Date: Thu, 18 Dec 2025 22:47:19 +0000
Message-ID: <468506.c3672572035@nixpkgs.nixlore.dev>
In-Reply-To: <468506@nixpkgs.nixlore.dev>
References: <468506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468506#issuecomment-3672572035
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libblake3.override { useTBB = false; }

Thanks for the tip

> it's not necessary; dragged in via libblake3 for more performant hashing, i believe

Last time I've tried to liberate Nix from openssl dependency, I was told openssl was there for more performant hashing. Now it pulls in libsodium, openssl AND libblake3 =/
