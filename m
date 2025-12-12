From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Fri, 12 Dec 2025 03:14:05 +0000
Message-ID: <469788.rc2612777230@nixpkgs.nixlore.dev>
In-Reply-To: <469788.rc2610636134@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.rc2610636134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2612777230
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/single-node.nix b/nixos/tests/rancher/single-node.nix

Managed to reproduce this on my laptop, should be fixed now. Probably some kind of timing issue.
