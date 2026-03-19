From: "HayyaSylvy" <HayyaSylvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Thu, 19 Mar 2026 18:56:49 +0000
Message-ID: <501336.c4092571032@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-4092571032
X-GitHub-Login: HayyaSylvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same thing happen, do you by any chance also have these messages in in your system logs? `.libvirtd-wrapp[13340]: Initialization of secret state driver failed: Invalid encryption key for the secret: Encryption key length must be '32' '/run/credentials/libvirtd.service/secrets-encryption-key'` or `Invalid encryption key for the secret: Encryption key length must be '32' '/run/credentials/libvirtd.service/secrets-encryption-key'`

i did, sometimes the error showed up as the same one you mentioned before returning to the one in the main post. And it turns out your solution actually worked it, it is working again. Thank you for the help :)
I'm still going to keep this open because this still seem odd... I didn't change anything on QEMU settings or with Libvirt secrets so this happening out of nowhere is still odd.
