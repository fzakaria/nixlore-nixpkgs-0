From: "rfaulhaber" <rfaulhaber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Tue, 19 Aug 2025 18:26:41 +0000
Message-ID: <430230.c3201761460@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3201761460
X-GitHub-Login: rfaulhaber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Was hoping I'd have the same luck but nope, double checked my logs and my symlinks and everything is fine. Upgraded nixpkgs and the issue still persists, EGL error is still showing up. Upgraded Niri though without upgrading nixpkgs and Niri is fine (I'm on the Niri master branch), so I'm wondering if something upstream changed.
> 
> I'm on the unstable channel, also using nvidia beta drivers package = config.boot.kernelPackages.nvidiaPackages.beta;

Tried the beta drivers, still no dice. Just updated everything and tried again with no luck.
