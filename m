From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdarr-node: Missing CCExtractor
Date: Fri, 03 Apr 2026 11:17:18 +0000
Message-ID: <505669.c4183055265@nixpkgs.nixlore.dev>
In-Reply-To: <505669@nixpkgs.nixlore.dev>
References: <505669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505669#issuecomment-4183055265
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
disabledModules = [ "services/misc/tdarr/node.nix" ];

imports = [
  (builtins.fetchurl {
    url = "https://raw.githubusercontent.com/Mistyttm/nixpkgs/fix-tdarr-module-bugs/nixos/modules/services/misc/tdarr/node.nix";
    sha256 = lib.fakeHash;
  })
];

services.tdarr = {
	# ... your config
}
```
