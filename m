From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Thu, 25 Sep 2025 12:25:51 +0000
Message-ID: <445812.rc2378913835@nixpkgs.nixlore.dev>
In-Reply-To: <445812.rc2378719330@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev> <445812.rc2378719330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#discussion_r2378913835
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix

You're right. I forgot that nixpkgs-review doesn't allow unsafe packages by default.
I'd revert upgrading libsignal-ffi though.
