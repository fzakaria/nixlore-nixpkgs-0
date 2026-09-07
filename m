From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmd: init at 2.8.3
Date: Mon, 07 Sep 2026 14:18:04 +0000
Message-ID: <499526.rc3950554373@nixpkgs.nixlore.dev>
In-Reply-To: <499526.patch.d0c4210702be@nixpkgs.nixlore.dev>
References: <499526@nixpkgs.nixlore.dev> <499526.patch.d0c4210702be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499526#discussion_r3950554373
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmd/package.nix b/pkgs/by-name/qm/qmd/package.nix

I think most of these parts can be move directly into mkDerivation or its passthru, then they can be referred to under finalAttrs.passthru.
