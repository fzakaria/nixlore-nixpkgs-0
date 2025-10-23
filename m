From: "ArmelClo" <ArmelClo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logisim-evolution: 3.9.0 -> 4.0.0
Date: Thu, 23 Oct 2025 16:31:58 +0000
Message-ID: <454934.rc2455932929@nixpkgs.nixlore.dev>
In-Reply-To: <454934.patch.50fccc29d7d8@nixpkgs.nixlore.dev>
References: <454934@nixpkgs.nixlore.dev> <454934.patch.50fccc29d7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454934#discussion_r2455932929
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix

Maybe add 
passthru.updateScript = nix-update-script { };

So this packages will update automatically next time
