From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 15:55:38 +0000
Message-ID: <563922.rc4028038721@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4028038721
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-shared-directories.nix b/nixos/tests/qemu-vm-shared-directories.nix

What would happen if we tried to run this test on a platform that doesn't support virtiofsd (such as darwin). Would it hit your evaluation warnings above, and then crash on the "host changes are not visible with cache=always" subtest at the end?
