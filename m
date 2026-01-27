From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snell: add updateScript
Date: Tue, 27 Jan 2026 16:08:21 +0000
Message-ID: <479289.rc2732761768@nixpkgs.nixlore.dev>
In-Reply-To: <479289.rc2732689276@nixpkgs.nixlore.dev>
References: <479289@nixpkgs.nixlore.dev> <479289.rc2732689276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479289#discussion_r2732761768
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snell/package.nix b/pkgs/by-name/sn/snell/package.nix

nixpkgs-update bot is hosted  on [x86_64-linux machine](https://github.com/nix-community/infra/blob/2929a3624bff77cb58f16f4b22cec64424ec2409/flake.nix#L97), so it is unnecessary to use pkgsCross.gnu64.

As [qzylinra](https://github.com/qzylinra) mentioned in https://github.com/NixOS/nixpkgs/pull/479289#issuecomment-3764968117,  this is used to make a clear distinction between the two systems.  Bitcomet has similar pattern. https://github.com/NixOS/nixpkgs/blob/f8159fb110823aec35833f82605eacdd41aacb71/pkgs/by-name/bi/bitcomet/package.nix#L87
