From: "i-do-cpp" <i-do-cpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.pycharm: 2025.3.3 -> 2026.1
Date: Wed, 08 Apr 2026 08:56:29 +0000
Message-ID: <506162.c4205043391@nixpkgs.nixlore.dev>
In-Reply-To: <506162@nixpkgs.nixlore.dev>
References: <506162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506162#issuecomment-4205043391
X-GitHub-Login: i-do-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested manually on x86_64-linux, works fine, exactly as PyCharm 2025.3 :+1: 

In case anyone wonders:
The advertised [Automatic Wayland detection](https://blog.jetbrains.com/platform/2026/02/wayland-by-default-in-2026-1-eap/) does not work with the pycharm nixos package.  
When running PyCharm 2026.1 from the upstream tarball with `steam-run` automatic wayland detection works.  
I had to force `-Dawt.toolkit.name=WLToolkit` in the VM options for wayland support to be enabled.

This should not be a blocker to merge this, as the 2026.1 package works just as well as 2025.3.
