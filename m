From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lichess-external-engine: init at a6ef15a
Date: Sat, 07 Feb 2026 11:43:44 +0000
Message-ID: <487931.rc2777452440@nixpkgs.nixlore.dev>
In-Reply-To: <487931.patch.4a55483f7c1a@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev> <487931.patch.4a55483f7c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931#discussion_r2777452440
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix

You should be directly using `python3Packages` here, to not have `python3Packages.callPackage` in `all-packages.nix`
