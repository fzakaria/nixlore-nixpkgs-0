From: "slendidev" <slendidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc+pyside2: Fix CMake 4 and add aarch64
Date: Wed, 08 Oct 2025 12:31:15 +0000
Message-ID: <449160.c3381294576@nixpkgs.nixlore.dev>
In-Reply-To: <449160@nixpkgs.nixlore.dev>
References: <449160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449160#issuecomment-3381294576
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into it not building on macos today.

EDIT: On aarch64-darwin (with my patch), shiboken2 does build for me (`nix build .#python312Packages.shiboken2`), before my patch it fails with an error saying that some outputs are not valid so checking is not possible. Sandboxing is not my forte so I don't know if this is an issue with my patch or not.
