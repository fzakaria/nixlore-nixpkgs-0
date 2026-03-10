From: "zenitraM" <zenitraM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: binary dumps core on desktop lock
Date: Tue, 10 Mar 2026 09:14:40 +0000
Message-ID: <498374.c4029820611@nixpkgs.nixlore.dev>
In-Reply-To: <498374@nixpkgs.nixlore.dev>
References: <498374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498374#issuecomment-4029820611
X-GitHub-Login: zenitraM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yhekma yes, I suspect most distro's packages may be affected if they didn't bring in the `ulimit -c0` from the upstream AppImage wrapper script.

Arch for example seems to be fine: https://gitlab.archlinux.org/archlinux/packaging/packages/bitwarden/-/blob/main/bitwarden.sh?ref_type=heads
