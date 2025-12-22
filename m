From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add support for extra UEFI drivers
Date: Mon, 22 Dec 2025 02:59:20 +0000
Message-ID: <459977.c3680146992@nixpkgs.nixlore.dev>
In-Reply-To: <459977@nixpkgs.nixlore.dev>
References: <459977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459977#issuecomment-3680146992
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right... but then I think this could also be `extraEspFiles`?

Also in that case, I think the logic in systemd-boot-builder should probably be extended to perform garbage collection on `extraEspFiles`, in that case.
