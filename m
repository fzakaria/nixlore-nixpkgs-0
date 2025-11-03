From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.2.1 -> 3.3.2
Date: Mon, 03 Nov 2025 09:12:51 +0000
Message-ID: <457258.c3479566704@nixpkgs.nixlore.dev>
In-Reply-To: <457258@nixpkgs.nixlore.dev>
References: <457258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457258#issuecomment-3479566704
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to 3.4.0 is blocked by pydantic, we need 2.12 but nixpkgs is currently on 2.11. I'll bump this in a later PR.

@litchipi I would like to merge the frontend file in the main package.nix, as this would allow nix-update to bump both the src hash and the yarn lock hash. Which should enable automatic updates via r-ryantm.
