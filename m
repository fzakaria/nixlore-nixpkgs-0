From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: remap rustc store path to break rust-src closure leak
Date: Sun, 31 May 2026 19:54:38 +0000
Message-ID: <502714.c4587901355@nixpkgs.nixlore.dev>
In-Reply-To: <502714@nixpkgs.nixlore.dev>
References: <502714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502714#issuecomment-4587901355
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made https://github.com/NixOS/nixpkgs/pull/526469 to address issues with cross-compilation introduced with this change when using `pkgs.rustc`
