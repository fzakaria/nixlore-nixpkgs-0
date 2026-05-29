From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: crash on startup, missing 32-bit libraries & steam now requires user namespaces
Date: Fri, 29 May 2026 14:25:47 +0000
Message-ID: <525154.c4576250355@nixpkgs.nixlore.dev>
In-Reply-To: <525154@nixpkgs.nixlore.dev>
References: <525154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525154#issuecomment-4576250355
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you able to repro inside a `build-vm`? (Requires more-than-default disk size and memory.)

Could you confirm that the output paths of steam-run and steam match those of `github:nixos/nixpkgs`?

What's in the hardware configuration?
