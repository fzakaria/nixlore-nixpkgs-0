From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam missing Library: Persists through NixOS re-installation.
Date: Thu, 30 Apr 2026 06:20:58 +0000
Message-ID: <514891.c4350141825@nixpkgs.nixlore.dev>
In-Reply-To: <514891@nixpkgs.nixlore.dev>
References: <514891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514891#issuecomment-4350141825
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> updated my system by deleting my flake.lock and running rebuild

Side note: your config should be under git or some version control system, and you update with `nix flake update`.

In any case, we'd need a lot more info about the system, at the very least output from `nix run nixpkgs#nix-info -- -m`, and how did you install steam? The more of your config you share, the faster we can point out anomalies. (Feel free to ignore reddit, by the way, that's usually the least-informed crowd - asking on discourse.nixos.org is usually the most fruitful for questions.)
