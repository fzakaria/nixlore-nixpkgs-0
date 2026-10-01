From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Thu, 01 Oct 2026 04:00:07 +0000
Message-ID: <566767.rc4151708305@nixpkgs.nixlore.dev>
In-Reply-To: <566767.rc4134639608@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev> <566767.rc4134639608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#discussion_r4151708305
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix

> I'm pretty sure its a upstream issue. vboot isnt something thats usually bing activated at development time and I guess this went under the radar since prod builders might run some LTS distros

If the flash layout uses vboot, then you use it no matter in development or not.
During development it may not be used by a RoT but the code is definitely used. At least that's what I do on Framework boards.
