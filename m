From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 12:20:22 +0000
Message-ID: <506150.rc3079363164@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3079060508@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3079060508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3079363164
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-env/package.nix b/pkgs/by-name/mp/mpm-env/package.nix

Even with the motivation to make the unwrapped version primary? And I won't be the first to use this naming pattern 

By default, I prefer for people to get the unwrapped version when they add `pkgs.mpm` to their configs
