From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spi-tools: init at 1.0.2
Date: Sun, 16 Nov 2025 13:03:57 +0000
Message-ID: <462036.rc2531942945@nixpkgs.nixlore.dev>
In-Reply-To: <462036.rc2531030770@nixpkgs.nixlore.dev>
References: <462036@nixpkgs.nixlore.dev> <462036.rc2531030770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462036#discussion_r2531942945
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spi-tools/package.nix b/pkgs/by-name/sp/spi-tools/package.nix

Ok, but why?
I just grep "mkDerivation rec" in pkgs/by-name and see, that a lot of packages using this code.
