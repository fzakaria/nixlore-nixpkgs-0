From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iso-image: ensure `boot.loader.grub.enable` is disabled by default
Date: Fri, 01 Aug 2025 05:02:21 +0000
Message-ID: <430027.c3142181535@nixpkgs.nixlore.dev>
In-Reply-To: <430027@nixpkgs.nixlore.dev>
References: <430027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430027#issuecomment-3142181535
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you thinking of `mkVMOverride`? `mkImageMediaOverride` has a priority of 60:

https://github.com/NixOS/nixpkgs/blob/531ef345f82f4fcaf04646b961963ed69f9c1f09/lib/modules.nix#L1388-L1391
