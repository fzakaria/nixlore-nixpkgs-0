From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] nixos: Drop scripted stage 1
Date: Mon, 12 Oct 2026 03:11:39 +0000
Message-ID: <573038.c6117059414@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038#issuecomment-6117059414
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mlyxshi No. It's still used in `pkgs/build-support/vm/default.nix`, and conceptually it's quite different from `makeInitrdNG`.
