From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Thu, 27 Aug 2026 11:55:33 +0000
Message-ID: <488785.rc3871449628@nixpkgs.nixlore.dev>
In-Reply-To: <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3871449628
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix

If this is needed only for tests but not the build, moving it to nativeCheckInputs is more appropriate place.
