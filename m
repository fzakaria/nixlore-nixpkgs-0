From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Mon, 02 Mar 2026 16:14:21 +0000
Message-ID: <484792.rc2873319287@nixpkgs.nixlore.dev>
In-Reply-To: <484792.patch.3376d1efb517@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev> <484792.patch.3376d1efb517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#discussion_r2873319287
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/miopen/update.sh b/pkgs/development/rocm-modules/miopen/update.sh

Specifically calling out this DVC stuff as odd, is there a nicer approach I'm missing than this script and the generated kdbs file full of s3 paths?
