From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: update dependencies
Date: Thu, 29 Oct 2026 17:06:34 +0000
Message-ID: <580508.c6503257746@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508#issuecomment-6503257746
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vectorcode and vimPlugins.vectorcode-nvim fails now because is overrides chromadb to an ancient version that still needs some of the dependencies (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ve/vectorcode/package.nix#L21)
But this should be fixed in vectorcode, not here. Also, since the project seems to be abandoned, removal could also be considered. But maybe that is a bit harsh, idk.

`seagoat` failure is unrelated (needs mcp <= 2.0.0)

`crewai` also seems to be unrelated
