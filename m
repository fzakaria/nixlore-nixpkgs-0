From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Fix cross compilation for gdalMinimal
Date: Tue, 08 Sep 2026 07:16:48 +0000
Message-ID: <554878.c5580916013@nixpkgs.nixlore.dev>
In-Reply-To: <554878@nixpkgs.nixlore.dev>
References: <554878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554878#issuecomment-5580916013
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm thanks for pointing that out, I did reproduce the failure and verify the fix a couple weeks ago, maybe the situation has changed and it's not broken anymore? Let me test again some time in the next few days

i built against the base for this PR branch (`git fetch upstream pull/554878/head:pr-554878 && git checkout pr-554878~1 && nix-build -A pkgsCross.aarch64-multiplatform.gdalMinimal`) & it built fine. are you perhaps using binfmt emulation, or building from a different build platform than me (x86_64-linux)?
