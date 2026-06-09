From: "dannyfaris" <dannyfaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clipse: 1.1.0 -> 1.2.1, add maintainer magicquark, modernise
Date: Tue, 09 Jun 2026 05:22:58 +0000
Message-ID: <528630.c4656399442@nixpkgs.nixlore.dev>
In-Reply-To: <528630@nixpkgs.nixlore.dev>
References: <528630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528630#issuecomment-4656399442
X-GitHub-Login: dannyfaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw tested on x86_64-linux (NixOS). Ran `nixpkgs-review pr 528630` - both packages built cleanly.

I also ran the resulting binaries:
1. **clipse (wayland default)** - CGO-free static binary; `clipse -v` → v1.2.1; `--help` lists the expected flags
2. **clipse-x11** - upstream `go test ./...` passes during build; `clipse -v` → v1.2.1; dynamically links `libX11`/`libXtst`/`libXi`, confirming the robotgo path works
