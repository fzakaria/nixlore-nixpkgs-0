From: "machitgarha" <machitgarha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waybar: Custom modules do not have access to installed packages
Date: Fri, 18 Jul 2025 21:47:24 +0000
Message-ID: <425797.c3090792892@nixpkgs.nixlore.dev>
In-Reply-To: <425797@nixpkgs.nixlore.dev>
References: <425797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425797#issuecomment-3090792892
X-GitHub-Login: machitgarha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly I'm a _little_ surprised that `/usr/bin/env` isn't accessible for systemd services

It is accessible, but cannot find anything because of the `$PATH`, as it doesn't even contain `/bin`.

Thanks for the workaround, and for the reply in general.
