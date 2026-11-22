From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-control-center: OS build is not displayed
Date: Sun, 22 Nov 2026 20:34:43 +0000
Message-ID: <480818.c7085383562@nixpkgs.nixlore.dev>
In-Reply-To: <480818@nixpkgs.nixlore.dev>
References: <480818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480818#issuecomment-7085383562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this item is now [hidden](https://gitlab.gnome.org/GNOME/gnome-control-center/-/blob/579424e8e19c73548f91d66519413f9a9ca57c6a/panels/system/about/cc-about-page.c#L953), since our `/etc/os-release` does not contain [`IMAGE_VERSION`](https://www.freedesktop.org/software/systemd/man/latest/os-release.html#IMAGE_VERSION=) parameter. But the copied text will still contain `(null)`
