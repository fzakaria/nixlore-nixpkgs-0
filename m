From: "rtucek" <rtucek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Tue, 10 Nov 2026 14:21:24 +0000
Message-ID: <554125.c6769770621@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-6769770621
X-GitHub-Login: rtucek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea for the new Kernel version (7_3) since the 7_2 is removed/deprecated? Now I'm getting error in updating my system even with this config:
> [...]

@mortymacs NVidia's driver with `595.91.07` works for me - although, I'm not using the open version. See https://github.com/rtucek/dotfiles/commit/03f42a77fe21e523487f43929b81384ae72384a2 for my approach.
