From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pumpkin: init at 0-unstable-2026-03-05
Date: Sat, 25 Apr 2026 03:30:54 +0000
Message-ID: <512627.c4317828742@nixpkgs.nixlore.dev>
In-Reply-To: <512627@nixpkgs.nixlore.dev>
References: <512627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512627#issuecomment-4317828742
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in your branch Rust is outdated: [1.92](https://github.com/NixOS/nixpkgs/blob/2078458bf3d00ecfb7e0c537039c36bef49de278/pkgs/development/compilers/rust/1_92.nix#L53) vs current [1.94](https://github.com/NixOS/nixpkgs/blob/2af030e5a57d2f7a4e86a18e67d772506a2ef6d4/pkgs/development/compilers/rust/1_94.nix#L53), and 1.94 allows using fresher commits of Pumpkin
