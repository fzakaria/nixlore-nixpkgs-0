From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsandbox: init at 0.4.6
Date: Wed, 08 Jul 2026 13:26:31 +0000
Message-ID: <523829.c4915267538@nixpkgs.nixlore.dev>
In-Reply-To: <523829@nixpkgs.nixlore.dev>
References: <523829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523829#issuecomment-4915267538
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. Actually 0.6.6 updated the libkrunfw fork to 5.5.0, which means no `kernelSrc` override would be needed~

One difference, however: the `postPatch` that's supposed to replace the kernel source tarball no longer works because of a local workaround in the microsandbox fork. You'll have to replace the `postPatch`, which means #539582 is not needed to start work on this (I filed it specifically so one doesn't have to override `postPatch`, but alas)
