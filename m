From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 08 Aug 2026 21:11:08 +0000
Message-ID: <443747.r4889610449@nixpkgs.nixlore.dev>
In-Reply-To: <443747@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#pullrequestreview-4889610449
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with both `nix-build -A pkgsCross.aarch64-multiplatform.pkgsStatic.gophernicus` and `nix-build -A gophernicus` on an `aarch64-darwin` system, aside from the changes I requested to get cross musl builds working lgtm.

Reviewed-by: Feyorsh <Feyorsh@users.noreply.github.com>
