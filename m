From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Fix cross compilation for gdalMinimal
Date: Mon, 07 Sep 2026 22:13:48 +0000
Message-ID: <554878.c5576120218@nixpkgs.nixlore.dev>
In-Reply-To: <554878@nixpkgs.nixlore.dev>
References: <554878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554878#issuecomment-5576120218
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what does this patch fix? i tried `nix-build -A pkgCross.aarch64-multiplatform.gdalMinimal` from x86_64-linux, and that produces basically the same output before and after with patch.
