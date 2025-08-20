From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: doesn't replace the docker socket with a symlink to its own
Date: Wed, 20 Aug 2025 08:59:48 +0000
Message-ID: <433630.c3204943282@nixpkgs.nixlore.dev>
In-Reply-To: <433630@nixpkgs.nixlore.dev>
References: <433630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433630#issuecomment-3204943282
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the build is isolated from the system, it can even happen on another machine altogether.

What should fail here is the activation of the new generation, and that's what's happening already, it fails because one of the systemd units fails.

I'm not sure we can do much better than that, honestly.
