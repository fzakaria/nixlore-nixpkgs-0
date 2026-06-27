From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 15:42:10 +0000
Message-ID: <532842.c4818887681@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#issuecomment-4818887681
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My suggestion is to have a lore-unwrapped that builds everything, and then three separate overlays that just expose the necessary artefact (lore, loreserver or liblore.so).
> 
> I don't necessarily want to have access to a loreserver with its ports open just so that I can use lore.

naming wise
i dont think `-unwrapped` quite fits here cause there's no wrapping going on here

IMO the `lore` package should build just the client and server could be built by .overriding it which would be provided as an alias
