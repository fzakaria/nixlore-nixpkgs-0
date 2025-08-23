From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: doesn't replace the docker socket with a symlink to its own
Date: Sat, 23 Aug 2025 12:43:19 +0000
Message-ID: <433630.c3216921764@nixpkgs.nixlore.dev>
In-Reply-To: <433630@nixpkgs.nixlore.dev>
References: <433630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433630#issuecomment-3216921764
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I didn't realise that systemd doesn't consider this a failure.

I'm not sure how to improve upon this though, since we rely on systemd to decide whether the activation was successful or not.
