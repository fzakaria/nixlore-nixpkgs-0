From: "Sharparam" <Sharparam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: 0.36.177 -> 0.39.26
Date: Thu, 28 May 2026 15:21:55 +0000
Message-ID: <469509.c4565597844@nixpkgs.nixlore.dev>
In-Reply-To: <469509@nixpkgs.nixlore.dev>
References: <469509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469509#issuecomment-4565597844
X-GitHub-Login: Sharparam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this blocked by something? The latest version of bicep is now [v0.43.8](https://github.com/Azure/bicep/releases/tag/v0.43.8).

Edit: [I updated the package in my personal Nix config repo](https://github.com/Sharparam/nix-config/blob/main/pkgs/by-name/bicep/package.nix) if anyone else needs an up to date version for now.

Also interesting as noted in that file: [The tests are currently broken upstream depending on what locale is set when running them](https://github.com/Azure/bicep/issues/19751).
