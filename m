From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/shells-environment: unsupported type for environment.shells
Date: Wed, 15 Apr 2026 12:04:56 +0000
Message-ID: <505356.c4251816581@nixpkgs.nixlore.dev>
In-Reply-To: <505356@nixpkgs.nixlore.dev>
References: <505356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505356#issuecomment-4251816581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works as expected
```
 :p lib.concatStringsSep "\n" (map toShellPath [ pkgs.bash "/run/current-system/sw/bin/nu" "/etc/profiles/per-user/mikilio/bin/nu" ])
/run/current-system/sw/bin/bash
/run/current-system/sw/bin/nu
/etc/profiles/per-user/mikilio/bin/nu
```
https://github.com/user-attachments/assets/d6b2e78d-b875-4b4b-8371-fec34d5c87a7

So I am not sure in what problem you ran.
