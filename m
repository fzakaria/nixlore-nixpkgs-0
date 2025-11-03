From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows.sdk: Seperate fetch & splat to try and fix Darwin
Date: Mon, 03 Nov 2025 22:24:36 +0000
Message-ID: <457306.rc2488035227@nixpkgs.nixlore.dev>
In-Reply-To: <457306.patch.6f068041da97@nixpkgs.nixlore.dev>
References: <457306@nixpkgs.nixlore.dev> <457306.patch.6f068041da97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457306#discussion_r2488035227
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/fetchWinSdk.nix b/pkgs/os-specific/windows/msvcSdk/fetchWinSdk.nix

It'd be great to see this centralised into `lib.licenses` at some point. Although I guess, unlike `lib.licenses.mspl`, this is unlikely to be reused since the license is specific to msvc.
