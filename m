From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: don't pass local flake evaluation flags to remote builders
Date: Sat, 27 Dec 2025 04:28:18 +0000
Message-ID: <474413.c3693660352@nixpkgs.nixlore.dev>
In-Reply-To: <474413@nixpkgs.nixlore.dev>
References: <474413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474413#issuecomment-3693660352
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that's much cleaner. I split `flake_eval_flags` and `flake_build_flags` and combined them at every call site. It's a bit more readable than having different permutations as different fields but let me know if you prefer another layout or naming convention.
