From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_compat: revert breaking upstream change
Date: Mon, 10 Nov 2025 10:35:31 +0000
Message-ID: <460292.c3510754116@nixpkgs.nixlore.dev>
In-Reply-To: <460292@nixpkgs.nixlore.dev>
References: <460292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460292#issuecomment-3510754116
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- odamex has a fix in https://github.com/NixOS/nixpkgs/pull/459626
- perl SDL is something i really want to drop, it has caused issues before
- frozenbubble depends on perl sdl
- soundtracker probably needs something along the lines of https://github.com/NixOS/nixpkgs/blob/6a941e54e14c5daeb9d24eef99775d40487678b3/pkgs/by-name/in/industrializer/package.nix#L55-L58
