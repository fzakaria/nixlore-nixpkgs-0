From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Thu, 13 Aug 2026 19:24:09 +0000
Message-ID: <534150.rc3778442775@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3778442775
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix

Why are we manually listing these? There's `lib.platforms.linux`.

Also, as I said, if you bring back `__darwinAllowLocalNetworking = true` it will build FINE on darwin, (without the sandbox).
