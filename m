From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpaw: mark as broken on aarch64-darwin
Date: Wed, 03 Sep 2025 08:40:09 +0000
Message-ID: <438998.c3248254012@nixpkgs.nixlore.dev>
In-Reply-To: <438998@nixpkgs.nixlore.dev>
References: <438998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438998#issuecomment-3248254012
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sheepforce I suspect the fix is to use ${lib.getDev libxc}/include for the include path, lib.getLib for the library path, etc. instead of constructing paths by appending.

That is worth a try! Let's see if #439784 builds with ofborg on darwin :)
