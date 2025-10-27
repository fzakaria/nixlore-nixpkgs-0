From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix: `ModuleNotFoundError: No module named 'zope.interface'`
Date: Mon, 27 Oct 2025 09:47:29 +0000
Message-ID: <455663.c3450383348@nixpkgs.nixlore.dev>
In-Reply-To: <455663@nixpkgs.nixlore.dev>
References: <455663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455663#issuecomment-3450383348
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This must be something wrong with your environment, e.g. a globally installed Python interpreter.

Isn't the entire point of a Nix shell that the host system not affect the Nix environment?

I'm also now able to reproduce this in two systems:
* macOS AArch64
* macOS AArch64 with a pure shell
* GitHub Actions (Ubuntu)

There is no system Python on the macOS systems.
