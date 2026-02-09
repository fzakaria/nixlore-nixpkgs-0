From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixel2svg: fix build, modernise, move to by-name
Date: Mon, 09 Feb 2026 21:41:46 +0000
Message-ID: <487923.rc2784661093@nixpkgs.nixlore.dev>
In-Reply-To: <487923.rc2784456768@nixpkgs.nixlore.dev>
References: <487923@nixpkgs.nixlore.dev> <487923.rc2784456768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487923#discussion_r2784661093
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel2svg/package.nix b/pkgs/by-name/pi/pixel2svg/package.nix

You're right, buts it's odd that the hook runs anyway? I'll update it, but why does this happen?
