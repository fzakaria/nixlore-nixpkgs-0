From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 13:03:22 +0000
Message-ID: <437197.rc2322065876@nixpkgs.nixlore.dev>
In-Reply-To: <437197.patch.f845fad06e31@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.patch.f845fad06e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322065876
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I have a feeling that there is something wrong with our current infra.  It makes no sense to me to add noises (`emacsPackages` here) just so that things can be built by hydra, checked by CI and searched.
