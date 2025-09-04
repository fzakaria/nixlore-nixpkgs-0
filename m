From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 14:09:23 +0000
Message-ID: <437197.rc2322322732@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2322065876@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2322065876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322322732
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

> Additionally mentioning emacsPackages in packages-config.nix is exactly such a thing

Having emacsPackages in packages-config.nix (and having it removed from aliases.nix in the future) is much less noisy than  having emacsPackages in all-packages.nix, at least for end-users.
