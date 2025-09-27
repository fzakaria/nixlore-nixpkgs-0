From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: broken suspend with powerManagement
Date: Sat, 27 Sep 2025 16:55:52 +0000
Message-ID: <446671.c3341917109@nixpkgs.nixlore.dev>
In-Reply-To: <446671@nixpkgs.nixlore.dev>
References: <446671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446671#issuecomment-3341917109
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it appears something has changed recently in said script, whose shebang currently points to /bin/bash and remains unpatched in the nixos build. this results in a silent failure to suspend for users with these options enabled.

I can't reproduce this, building `nixpkgs/nixos-unstable#linuxPackages.nvidiaPackages.latest^out` yields a `result/bin/nvidia-sleep.sh` file that starts with `#!/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash`
