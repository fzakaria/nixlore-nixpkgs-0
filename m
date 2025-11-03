From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Mon, 03 Nov 2025 11:03:32 +0000
Message-ID: <458071.c3479964161@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-3479964161
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems my local build has `/nix/store/v432wy1mvhlys52h5pk36892d7hwagy6-bcachefs-tools-1.31.11/lib` in the runpath, while the build on hydra has it 'XXXX'-ed out?

Doesn't even seem relevant in practice, as that lib directory only has udev rules anyway - but would be good to understand what's going on.
