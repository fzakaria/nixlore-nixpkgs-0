From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Tue, 28 Jul 2026 06:43:21 +0000
Message-ID: <543446.c5100851530@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5100851530
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TLATER I don't have `/run/current-system/etc/bashrc` on my system at all. I do have `/run/current-system/etc/set-environment` which appeears to be POSIX but all variables exported from there are available within my shell so that seems like a non-issue.
As for correctness, any solution that makes NixOS (and nixpkgs by extension) less reliant on bash is a more correct one than a solution that marries us to bash even further.

@koffydrop fish is my point of reference here since it is fully supported by NixOS despite not being POSIX-compatible.
