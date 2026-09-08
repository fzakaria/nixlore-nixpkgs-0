From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmd: init at 2.8.3
Date: Tue, 08 Sep 2026 01:37:19 +0000
Message-ID: <499526.rc3953596132@nixpkgs.nixlore.dev>
In-Reply-To: <499526.patch.d0c4210702be@nixpkgs.nixlore.dev>
References: <499526@nixpkgs.nixlore.dev> <499526.patch.d0c4210702be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499526#discussion_r3953596132
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmd/package.nix b/pkgs/by-name/qm/qmd/package.nix

We can move this directly to installCheckPhase so it gets run in every build.
