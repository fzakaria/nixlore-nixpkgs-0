From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Tue, 21 Apr 2026 15:09:24 +0000
Message-ID: <511860.c4289635217@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4289635217
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you restart the nix-daemon afterward?

Yes.

> Maybe an issue with the version of nix? Are you running lix or some alternative implementation?

No. If anything maybe you are using an alternative implementation. Maybe DetSys' nix? Because I am using the new [nix-installer](https://github.com/NixOS/nix-installer) and I don't know where this `2.34.6+1` version comes from (I just run a `nix upgrade-nix` and this put me in `2.34.6` version).
