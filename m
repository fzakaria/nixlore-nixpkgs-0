From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: do not put both static and shared libdir in `zlib.pc`
Date: Fri, 16 Oct 2026 06:49:39 +0000
Message-ID: <574432.c6209831242@nixpkgs.nixlore.dev>
In-Reply-To: <574432@nixpkgs.nixlore.dev>
References: <574432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574432#issuecomment-6209831242
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a comment explaining that behavior: https://github.com/NixOS/nixpkgs/blob/ddd0d22ab4d5264bb6a70aaef67c827a3f9a28cc/pkgs/development/libraries/zlib/default.nix#L6-L20

FWIW I'd tend to agree with you, but it looks like upstream disagrees
