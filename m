From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localsend: 1.17.0 -> 1.18.1
Date: Fri, 21 Aug 2026 02:46:05 +0000
Message-ID: <554901.rc3826886698@nixpkgs.nixlore.dev>
In-Reply-To: <554901.patch.8c7b5459fdc4@nixpkgs.nixlore.dev>
References: <554901@nixpkgs.nixlore.dev> <554901.patch.8c7b5459fdc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554901#discussion_r3826886698
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix

The `update.sh` here does more things such as updating the `pubspec.lock.json`, but something is broken, thus blocking the [update bot](https://nix-community.github.io/nixpkgs-update/details/)

Please see logs at: https://nixpkgs-update-logs.nix-community.org/localsend/2026-08-18.log
