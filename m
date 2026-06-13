From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/systemd.nix: `systemd.mounts`: Unit names not properly derived
Date: Sat, 13 Jun 2026 11:14:25 +0000
Message-ID: <515270.c4698357919@nixpkgs.nixlore.dev>
In-Reply-To: <515270@nixpkgs.nixlore.dev>
References: <515270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515270#issuecomment-4698357919
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Seikm this issue is about escaping of paths like `/mnt/./foo`, which is fixed.

Non-ASCII paths are probably worth another issue, please create one and link to here.
