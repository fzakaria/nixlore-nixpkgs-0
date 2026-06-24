From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntfs3g: unable to mount with kernel ntfs driver
Date: Wed, 24 Jun 2026 00:47:05 +0000
Message-ID: <534620.c4784852337@nixpkgs.nixlore.dev>
In-Reply-To: <534620@nixpkgs.nixlore.dev>
References: <534620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534620#issuecomment-4784852337
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried removing ntfs-3g from system.fsPackages?
Removing ntfs or ntfs-3g from boot.supportedFilesystems and having the kernel driver loaded should allow it to mount.
