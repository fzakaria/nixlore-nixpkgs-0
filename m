From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Tue, 27 Jan 2026 16:20:07 +0000
Message-ID: <479289.rc2732812297@nixpkgs.nixlore.dev>
In-Reply-To: <479289.rc2732688013@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.rc2732688013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2732812297
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix

Initially, this PR was implemented in this way. Later, qzylinra suggested a different [approach](https://github.com/NixOS/nixpkgs/pull/479289#issuecomment-3764968117) that avoids the need for additional files(source.nix/update.sh). The update.sh is more suitable for package with complex source logic.
