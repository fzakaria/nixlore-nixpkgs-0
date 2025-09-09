From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fails to run install script when having xen enabled
Date: Tue, 09 Sep 2025 22:44:30 +0000
Message-ID: <441473.c3272507995@nixpkgs.nixlore.dev>
In-Reply-To: <441473@nixpkgs.nixlore.dev>
References: <441473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441473#issuecomment-3272507995
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested BIOS boot paths after the rebase but it seems this function is only used on the EFI path. I'll push an MR to fix it.
