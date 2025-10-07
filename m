From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: replace lvm2 binary paths
Date: Tue, 07 Oct 2025 17:19:41 +0000
Message-ID: <449150.c3377826810@nixpkgs.nixlore.dev>
In-Reply-To: <449150@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150#issuecomment-3377826810
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can at least test that your changes compile and don't break existing tested functionality with `nix-build -A nixosTests.libvirtd` . That obviously won't exercise your changes without adding some steps to the tests. You can see the zfs test here: https://github.com/NixOS/nixpkgs/blob/11b98d298fa6e6e39e8c6e3291e6c74295ac96fd/nixos/tests/libvirtd.nix#L53-L58
