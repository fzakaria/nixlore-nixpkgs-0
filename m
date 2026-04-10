From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Fri, 10 Apr 2026 19:33:59 +0000
Message-ID: <507234.c4226285732@nixpkgs.nixlore.dev>
In-Reply-To: <507234@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#issuecomment-4226285732
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also adjust the `passthru.updateScript`? r-ryantm would submit a downgrade back to the latest stable version if we merged this as-is. You can test the update script locally by running `nix-shell maintainers/scripts/update.nix --argstr package foxotron`.

Edit: And please retitle the commit to `foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20`.
