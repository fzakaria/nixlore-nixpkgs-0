From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test `nixosTests.podman`: sleep: command not found
Date: Wed, 17 Sep 2025 20:51:12 +0000
Message-ID: <443423.c3304526649@nixpkgs.nixlore.dev>
In-Reply-To: <443423@nixpkgs.nixlore.dev>
References: <443423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443423#issuecomment-3304526649
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a) Is the runtimeShell replacement needed? /bin/sh should always be there.

Yes, but it's better not to use it.

> b) I think, this should also go behind the "if on linux" condition

Right, since it's a systemd thing, it's probably linux-only.

> c) Do you open a PR?

I suppose I can, but I don't use podman. I just noticed your issue and got curious.
