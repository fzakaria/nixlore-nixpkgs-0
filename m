From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty: Failed to create an EGL display
Date: Thu, 28 Aug 2025 18:56:41 +0000
Message-ID: <437888.c3234605975@nixpkgs.nixlore.dev>
In-Reply-To: <437888@nixpkgs.nixlore.dev>
References: <437888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437888#issuecomment-3234605975
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We (as in Ghostty's GTK maintainers) have been getting this from a lot of people but it seems like it's introduced by a breaking ABI change in Mesa 25.2.0 where apps linked against libwayland 1.23 will just stop working. This seems to have affected Kitty as well, and it's decidedly not a Ghostty bug. See https://gitlab.freedesktop.org/mesa/mesa/-/issues/13719
