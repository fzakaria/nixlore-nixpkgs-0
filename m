From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go: build PIE by default
Date: Wed, 17 Sep 2025 16:55:41 +0000
Message-ID: <442965.c3303839897@nixpkgs.nixlore.dev>
In-Reply-To: <442965@nixpkgs.nixlore.dev>
References: <442965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442965#issuecomment-3303839897
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have all of `nix build .#{,pkgsCross.aarch64-multiplatform.,pkgsMusl.,pkgsStatic.}{syncthing,clickhouse-backup,go}` building with the latest commit, not sure if the approach is ok.
