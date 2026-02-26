From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 21:52:22 +0000
Message-ID: <493934.c3969449362@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969449362
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, for me, `nix repl` reports `true`:
```
Nix 2.31.3
Type :? for help.
nix-repl> :lf .
warning: Git tree '/home/rharish/nix-configs' is dirty
Added 12 variables.
_type, dirtyRev, dirtyShortRev, inputs, lastModified, lastModifiedDate, narHash, nixosConfigurations, outPath, outputs, sourceInfo, submodules

nix-repl> outputs.nixosConfigurations.raime.config.security.polkit.enable
true
```

Although IDK if the containers inside them have them enabled, as I can't open a shell inside them to test.
