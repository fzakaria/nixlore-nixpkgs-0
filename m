From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux Kernel 6.16
Date: Sun, 03 Aug 2025 15:52:17 +0000
Message-ID: <429888.c3148508939@nixpkgs.nixlore.dev>
In-Reply-To: <429888@nixpkgs.nixlore.dev>
References: <429888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429888#issuecomment-3148508939
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly I am getting this same failure despite having `boot.kernelPackages = pkgs.linuxKernel.linux_6_15`.

EDIT: This is because I'm installing the linux-manual package, which depends on the latest kernel, not the boot kernel.
