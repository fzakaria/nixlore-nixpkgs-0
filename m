From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itch-dl: fix build (allow lxml==6)
Date: Tue, 02 Sep 2025 03:40:21 +0000
Message-ID: <439410.rc2314839741@nixpkgs.nixlore.dev>
In-Reply-To: <439410.patch.308f77bfb594@nixpkgs.nixlore.dev>
References: <439410@nixpkgs.nixlore.dev> <439410.patch.308f77bfb594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439410#discussion_r2314839741
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itch-dl/package.nix b/pkgs/by-name/it/itch-dl/package.nix

Does adding lxml to the existing pythonRelaxDeps list work? If yes that seems cleaner.
