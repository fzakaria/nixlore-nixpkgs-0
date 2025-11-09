From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 258.1 -> 258.2
Date: Sun, 09 Nov 2025 06:05:38 +0000
Message-ID: <459973.rc2507624716@nixpkgs.nixlore.dev>
In-Reply-To: <459973.patch.32220aae456b@nixpkgs.nixlore.dev>
References: <459973@nixpkgs.nixlore.dev> <459973.patch.32220aae456b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459973#discussion_r2507624716
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -221,16 +221,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      url = "https://github.com/systemd/systemd/commit/8b4ee3d68d2e70d9a396b74d155eab3b11763311.patch";
> -      hash = "sha256-JJDaSHQjd1QZ18CQHq40viB0AF/0MiescmZUcc/6LDg=";
> -    })
> -    (fetchpatch {
> -      url = "https://github.com/systemd/systemd/commit/13b0e7fc6d2623800ba04b104f3b628388c9f5e6.patch";
> -      hash = "sha256-X+tY3NjfRJpF6wvd++xEps0DIFTbX/6Zw9oO4Y9FmNI=";
> -    })
> -

In 258, I included the whole PR these were from. In 258.1, only one of them was backported, so I just included the other two specifically here. Now in 258.2, the one I actually cared about (8b4ee3d68d2e70d9a396b74d155eab3b11763311) was backported, but the other one wasn't. Given the last one wasn't anything all that important and wasn't deemed worth backporting upstream, I figure we should just drop it too.
