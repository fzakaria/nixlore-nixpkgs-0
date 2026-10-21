From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback)
Date: Wed, 21 Oct 2026 23:39:09 +0000
Message-ID: <576406.c6329004991@nixpkgs.nixlore.dev>
In-Reply-To: <576406@nixpkgs.nixlore.dev>
References: <576406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576406#issuecomment-6329004991
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>           subdir=lib/modules/${config.boot.kernelPackages.kernel.version}

Had to use `config.boot.kernelPackages.kernel.modDirVersion` to make it work with Linux-Zen.
