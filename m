From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 3.9.4 -> 3.10.4
Date: Wed, 17 Dec 2025 03:26:52 +0000
Message-ID: <462771.c3663471899@nixpkgs.nixlore.dev>
In-Reply-To: <462771@nixpkgs.nixlore.dev>
References: <462771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462771#issuecomment-3663471899
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of bitwarden-desktop is flaky.

On my laptop (Intel i7-11370H, NixOS on WSL), after rebasing this branch against master, `nix-instantiate -A bitwarden-desktop` produces the derivation `/nix/store/g7wnd4pd5mz4bs790jw9kxdhbc0w7xn3-bitwarden-desktop-2025.12.0.drv`. `nix-build`ing that sometimes succeeds, and produces `/nix/store/3xlmxv4z9ylcvd7dsg7rqva5h65h671k-bitwarden-desktop-2025.12.0`. I have ran `nix-build /nix/store/g7wnd4pd5mz4bs790jw9kxdhbc0w7xn3-bitwarden-desktop-2025.12.0.drv --check` three times, and it has succeeded twice and failed three times.

On the community builder, `nix-instantiate` produces the same derivation, yet building that derivation fails. I have retried five times, and it has failed every time.
