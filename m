From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopia: 0.22.0 -> 0.22.2
Date: Wed, 26 Nov 2025 17:59:11 +0000
Message-ID: <465038.rc2565993869@nixpkgs.nixlore.dev>
In-Reply-To: <465038.rc2565943921@nixpkgs.nixlore.dev>
References: <465038@nixpkgs.nixlore.dev> <465038.rc2565943921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465038#discussion_r2565993869
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix

Thanks for digging into this! That matches what I found, too. It appears this was originally introduced for POSIX systems to address issues with FUSE support on ARM-based Macs in 2021.
