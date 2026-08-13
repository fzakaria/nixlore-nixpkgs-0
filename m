From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: more backports
Date: Thu, 13 Aug 2026 13:38:26 +0000
Message-ID: <552221.c5281179689@nixpkgs.nixlore.dev>
In-Reply-To: <552221@nixpkgs.nixlore.dev>
References: <552221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552221#issuecomment-5281179689
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs_unstable doesn't often get updated, but when people who care bother they bump it to the latest commit on a zfs staging branch. This doesn't seem to happen as frequently any more, and I don't bother with it, so we just pull it forward when handling regular releases. 

If these patches are both in https://github.com/openzfs/zfs/commits/zfs-2.4.4-staging/ then we could update zfs_unstable to a rev on that branch for the same end result. There's comments to this effect in https://github.com/NixOS/nixpkgs/blob/cceff4f5149a5c304ac53d5ef2f30394e0fa8d3e/pkgs/os-specific/linux/zfs/unstable.nix#L15-L18
