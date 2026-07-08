From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microsandbox: init at 0.4.6
Date: Wed, 08 Jul 2026 11:39:12 +0000
Message-ID: <523829.c4914390473@nixpkgs.nixlore.dev>
In-Reply-To: <523829@nixpkgs.nixlore.dev>
References: <523829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523829#issuecomment-4914390473
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this PR still active?

I have a newer version (0.6.2) in my private flake, and it fully builds from source, incl. agentd and libkrunfw (in separate derivations); unfortunately #526026 broke the way I was overriding `kernelSrc` in libkrunfw and I don't yet know how to fix it so it stays compatible with `__structuredAttrs`.
