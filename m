From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 09:34:00 +0000
Message-ID: <519627.rc3233065309@nixpkgs.nixlore.dev>
In-Reply-To: <519627.rc3231593718@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev> <519627.rc3231593718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#discussion_r3233065309
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-secret-bridge/Cargo.lock b/pkgs/by-name/ni/nix-secret-bridge/Cargo.lock

Agreed. The copied lockfile was unnecessary; I changed the package to use the upstream lockfile from the fetched source via `cargoLock.lockFile = "${src}/Cargo.lock";` and removed `pkgs/by-name/ni/nix-secret-bridge/Cargo.lock`.
