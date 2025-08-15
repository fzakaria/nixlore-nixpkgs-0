From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supabase-cli: 2.23.7 -> 2.33.9
Date: Fri, 15 Aug 2025 22:37:23 +0000
Message-ID: <431891.c3192921017@nixpkgs.nixlore.dev>
In-Reply-To: <431891@nixpkgs.nixlore.dev>
References: <431891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431891#issuecomment-3192921017
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon The `nixpkgs` flake registry entry points to the `nixpkgs-unstable` branch (at least on gha, see output of `nix flake metadata nixpkgs`), so you just built the old version of this package. The new version doesn't actually build because only the FOD hashes have been updated, but not the `version`. See https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17000589882
