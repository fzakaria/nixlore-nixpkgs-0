From: "yueyinqiu" <yueyinqiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] never-idle: init at 0.2.4
Date: Fri, 20 Nov 2026 13:10:21 +0000
Message-ID: <590786.rc4642815545@nixpkgs.nixlore.dev>
In-Reply-To: <590786.rc4642481028@nixpkgs.nixlore.dev>
References: <590786@nixpkgs.nixlore.dev> <590786.rc4642481028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590786#discussion_r4642815545
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/never-idle/package.nix b/pkgs/by-name/ne/never-idle/package.nix

Thanks! Added `platforms = lib.platforms.unix ++ lib.platforms.windows;`. I based this on other Go packages that carry a Windows build, e.g. cloudflared. I'm new to contributing packages to nixpkgs, so please let me know if it should be narrower.
