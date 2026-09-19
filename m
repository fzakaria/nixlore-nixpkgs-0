From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 260.2 -> 260.4
Date: Sat, 19 Sep 2026 08:48:47 +0000
Message-ID: <558350.c5740583354@nixpkgs.nixlore.dev>
In-Reply-To: <558350@nixpkgs.nixlore.dev>
References: <558350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558350#issuecomment-5740583354
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `nixosTests.switchTest` and is currently blocking the `nixos-26.05` channel.  Log e.g.: https://hydra.nixos.org/build/346068174/step/280/log/tail
> restarting systemd...
Error: systemd daemon reexecute failed, timeout after 180s
