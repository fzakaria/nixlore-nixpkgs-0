From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virt-secret-init-encryption.service fails to start
Date: Fri, 06 Mar 2026 23:19:23 +0000
Message-ID: <496836.c4014731794@nixpkgs.nixlore.dev>
In-Reply-To: <496836@nixpkgs.nixlore.dev>
References: <496836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496836#issuecomment-4014731794
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@phip1611](https://github.com/phip1611) It is possible to remove /usr/bin/env in a NixOS system by setting NixOS option environment.usrbinenv to null

you can read this as a source of this hack with usrbinenv. it was done to replace coreutils env with NixOS's own version
https://github.com/NixOS/nixpkgs/pull/12474
