From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/refind: Broken with boot.loader.efi.canTouchEfiVariables = false
Date: Tue, 14 Oct 2025 22:02:04 +0000
Message-ID: <452075.c3403758477@nixpkgs.nixlore.dev>
In-Reply-To: <452075@nixpkgs.nixlore.dev>
References: <452075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452075#issuecomment-3403758477
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect the cause is refind.conf being installed to `EFI/refind` while the .efi file is in `EFI/BOOT`.

If you move the file, does it fix this?
