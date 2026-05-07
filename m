From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 22:13:36 +0000
Message-ID: <516854.c4401567323@nixpkgs.nixlore.dev>
In-Reply-To: <516854@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#issuecomment-4401567323
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. So, it appears to work fine now on the luarocks version.

It uses only the nix-generated wrapper, excludes the wrapper luarocks adds which does the exact same thing minus an extra path, and no longer uses the makefile to patch the file directly with the cpath addition.

I think this is good enough?
