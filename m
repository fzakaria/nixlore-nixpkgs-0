From: "chr314" <chr314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Thu, 14 Aug 2025 10:50:36 +0000
Message-ID: <430230.c3188006605@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3188006605
X-GitHub-Login: chr314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was hoping I'd have the same luck but nope, double checked my logs and my symlinks and everything is fine. Upgraded nixpkgs and the issue still persists, EGL error is still showing up. Upgraded Niri though without upgrading nixpkgs and Niri is fine (I'm on the Niri master branch), so I'm wondering if something upstream changed.

I'm on the unstable channel, also using nvidia beta drivers package = config.boot.kernelPackages.nvidiaPackages.beta;
