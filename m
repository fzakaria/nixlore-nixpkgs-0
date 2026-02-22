From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Sun, 22 Feb 2026 13:17:49 +0000
Message-ID: <493017.c3940927458@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3940927458
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a UEFI system (seems like it)? If yes, please check that `/sys/firmware/efi/efivars` is present.
