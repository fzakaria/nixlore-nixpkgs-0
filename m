From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver: unable to resume from suspend
Date: Mon, 06 Jul 2026 19:28:13 +0000
Message-ID: <539036.c4896827328@nixpkgs.nixlore.dev>
In-Reply-To: <539036@nixpkgs.nixlore.dev>
References: <539036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539036#issuecomment-4896827328
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues are really situational so I'm not really able to give any specific advise, but you should probably check the following approaches:
1. Try the newest driver from `nixos-unstable` to see if it is a bug fixed by nvidia: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/default.nix#L74-L79
2. Grab the stable driver from `nixos-25.11` and see if that resolves the problem: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/os-specific/linux/nvidia-x11/default.nix#L75-L80
    - If this is still broken then the problem is not the nvidia driver itself, but something around it.
