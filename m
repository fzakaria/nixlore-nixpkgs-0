From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixel2svg: fix build, modernise, move to by-name
Date: Mon, 09 Feb 2026 22:04:55 +0000
Message-ID: <487923.rc2784747734@nixpkgs.nixlore.dev>
In-Reply-To: <487923.rc2784456768@nixpkgs.nixlore.dev>
References: <487923@nixpkgs.nixlore.dev> <487923.rc2784456768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487923#discussion_r2784747734
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel2svg/package.nix b/pkgs/by-name/pi/pixel2svg/package.nix

in fact,  `doInstallCheck = true` actually does nothing here 😄 
https://github.com/NixOS/nixpkgs/blob/2fe023173136f66b7e97b54cee3e51c0ab1c7e11/pkgs/development/interpreters/python/mk-python-derivation.nix#L113
