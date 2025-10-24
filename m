From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.lux-lua: symlink to 5.1 directory
Date: Fri, 24 Oct 2025 16:54:42 +0000
Message-ID: <455208.c3444075899@nixpkgs.nixlore.dev>
In-Reply-To: <455208@nixpkgs.nixlore.dev>
References: <455208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455208#issuecomment-3444075899
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any scenario where installing to share/lua/jit/lux.so make sense?

Lux can be bundled with multiple lux-lua libs (thats what the release artifacts do and hence why the xtask installs to `jit`).
If you want to recreate a bundle with all lux-lua libs, you're going to want `jit/lux.so` in its own directory.
