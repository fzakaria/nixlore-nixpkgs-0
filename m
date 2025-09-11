From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Thu, 11 Sep 2025 18:41:43 +0000
Message-ID: <438765.c3282211531@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3282211531
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only committers can pin issues.

Anyway - I would say a sensible suggestion is to disable tests if the kernel is broken.
We know which versions are broken, we can disable the tests only in those narrow cases.

Since we can't purely determine the current system's kernel in nix code, it'd have to be done in bash directly. (I don't know an easy way to do that but I can look into it later today if no one else gets to it first.)
