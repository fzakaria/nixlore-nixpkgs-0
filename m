From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: 1.112.01907 fails to build on aarch64-darwin
Date: Tue, 14 Apr 2026 20:57:27 +0000
Message-ID: <509532.c4247101474@nixpkgs.nixlore.dev>
In-Reply-To: <509532@nixpkgs.nixlore.dev>
References: <509532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509532#issuecomment-4247101474
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Solved by 051da568320af663533b070b3affe2b775114752 (#509497), and vscodium uses the same builder:

https://github.com/NixOS/nixpkgs/blob/b645e24fbf0117df20175d4524c1bdd3c13386ba/pkgs/applications/editors/vscode/vscodium.nix#L4
