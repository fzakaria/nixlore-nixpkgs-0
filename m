From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman-tui: Podman cannot find any default service to connect
Date: Mon, 07 Dec 2026 12:08:02 +0000
Message-ID: <598595.c7481515840@nixpkgs.nixlore.dev>
In-Reply-To: <598595@nixpkgs.nixlore.dev>
References: <598595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598595#issuecomment-7481515840
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info/pointers.

In my case, because I'm running Podman rootless, executing `podman system connection add --default local unix:///run/user/$(id -u)/podman/podman.sock` solved the issue.

I can see a default connection now created.
