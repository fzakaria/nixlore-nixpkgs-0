From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 18 Jul 2026 12:33:06 +0000
Message-ID: <537215.c5011263794@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5011263794
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s a patch against pkgs/by-name/cl/claude-desktop/package.nix with the fixes from my test run (libglvnd/EGL, dieWithParent, --replace-fail ASAR patches, /usr/bin helpers, mainProgram). Applies with patch -p1 < claude-desktop-nixpkgs.patch on this branch. Happy to open a PR if you’d rather take it that way.

[claude-desktop-nixpkgs.patch](https://github.com/user-attachments/files/30150935/claude-desktop-nixpkgs.patch)
