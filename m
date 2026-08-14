From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd/initrd: Sporadic boot issues with fsType="auto"
Date: Fri, 14 Aug 2026 09:02:59 +0000
Message-ID: <549440.c5291502042@nixpkgs.nixlore.dev>
In-Reply-To: <549440@nixpkgs.nixlore.dev>
References: <549440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549440#issuecomment-5291502042
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the easy fix is to set boot.kernelModules

But there is definitely something racing here and would be fun to find out
