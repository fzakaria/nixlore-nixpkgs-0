From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Wed, 03 Dec 2025 20:49:58 +0000
Message-ID: <466666.c3608788121@nixpkgs.nixlore.dev>
In-Reply-To: <466666@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#issuecomment-3608788121
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for pointing this gap out, and providing some great solutions. I went ahead and fixed up a couple things, added some support for a couple other compressions that were missing.

Ah nice. Yeah silly me not just linking the dir with `linkFarm`, which is definitely more maintainable if other packages are added to the QEMU `libexec` path, for example.
