From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pip: unvendor dependencies
Date: Sun, 29 Nov 2026 21:19:54 +0000
Message-ID: <580509.c7262789616@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509#issuecomment-7262789616
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding `pkg-resources-backport` to native inputs

That doesn't make a difference.

> is probably not actually caused directly by this pip change (other than changed propagation)

I think it is. It's the same problem that required us to disable some pip-tools tests.
