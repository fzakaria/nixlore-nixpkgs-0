From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scroll-reverser: fix "app is damaged" error on launch
Date: Thu, 13 Aug 2026 15:43:36 +0000
Message-ID: <551917.rc3776827578@nixpkgs.nixlore.dev>
In-Reply-To: <551917.rc3767938646@nixpkgs.nixlore.dev>
References: <551917@nixpkgs.nixlore.dev> <551917.rc3767938646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551917#discussion_r3776827578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix

I think we want to do it like https://github.com/NixOS/nixpkgs/blob/6bcaade2b8191272676ce06e71c3401e8583cf97/pkgs/by-name/cm/cmux/package.nix#L25 in the unpackPhase
