From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amethyst-mod-manager: cannot find -lsqlite3: No such file or directory
Date: Tue, 10 Nov 2026 14:33:13 +0000
Message-ID: <586089.c6770062456@nixpkgs.nixlore.dev>
In-Reply-To: <586089@nixpkgs.nixlore.dev>
References: <586089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586089#issuecomment-6770062456
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has already been addressed in https://github.com/NixOS/nixpkgs/pull/584263. The next nixpkgs update should have the fix. In the meantime, you can run this to build Amethyst: `NIXPKGS_ALLOW_UNFREE=1 nix run github:NixOS/nixpkgs/master#amethyst-mod-manager --impure`
