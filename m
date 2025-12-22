From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zfs_2_4: init at 2.4.0
Date: Mon, 22 Dec 2025 13:32:10 +0000
Message-ID: <472150.c3682110833@nixpkgs.nixlore.dev>
In-Reply-To: <472150@nixpkgs.nixlore.dev>
References: <472150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472150#issuecomment-3682110833
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right, I did have that, but I never noticed them diverging before:
https://github.com/jakubgs/nixos-config/blob/80b276dcf5514f55ecd870ca417781d6f4075722/roles/base/default.nix#L36

After removing `zfs` and `zfstools` it looks correct:
```
 > zfs --version
zfs-2.4.0-1
zfs-kmod-2.4.0-1
```
Had no idea it worked like that, thanks for the hint.
