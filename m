From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraftServers: move to by-name
Date: Wed, 13 May 2026 11:18:53 +0000
Message-ID: <512168.c4440371175@nixpkgs.nixlore.dev>
In-Reply-To: <512168@nixpkgs.nixlore.dev>
References: <512168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512168#issuecomment-4440371175
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimward, you have to refactor this to do what the readme is suggesting for multi version packages.

Instead of exposing an atrrset of packages in package.nix, you need to turn that into a single derivation. And in all-packages.nix you have to do the trick mentioned in the section you linked. So recurseForDerivations removed and the full attrset needs to be refactored.
