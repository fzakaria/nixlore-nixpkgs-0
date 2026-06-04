From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: rename conflicting src attribute
Date: Thu, 04 Jun 2026 20:39:30 +0000
Message-ID: <528116.rc3358754121@nixpkgs.nixlore.dev>
In-Reply-To: <528116.patch.d4fb7e627b18@nixpkgs.nixlore.dev>
References: <528116@nixpkgs.nixlore.dev> <528116.patch.d4fb7e627b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528116#discussion_r3358754121
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix

I think the instruction is wrong, since `requireFile` wants `"Balatro-${finalAttrs.version}.exe"`, but this adds a `Balatro.exe`
