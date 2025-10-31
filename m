From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Fri, 31 Oct 2025 09:50:53 +0000
Message-ID: <448763.c3472196866@nixpkgs.nixlore.dev>
In-Reply-To: <448763@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#issuecomment-3472196866
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this broke `nixosTests.gitlab`, which is now blocking the `nixos-unstable` channel.

For logs see e.g. https://hydra.nixos.org/build/311472500
