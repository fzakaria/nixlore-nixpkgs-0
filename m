From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Mon, 09 Mar 2026 20:00:14 +0000
Message-ID: <493017.c4026482925@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-4026482925
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have just now found out that even thought efibootmgr complains about a boot entry not existing it does add limine to the boot entries. that complaint is what causes the python script to fail.
