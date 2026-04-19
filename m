From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin regressions from autoconf update on staging-next
Date: Sun, 19 Apr 2026 19:11:10 +0000
Message-ID: <511329.c4276615395@nixpkgs.nixlore.dev>
In-Reply-To: <511329@nixpkgs.nixlore.dev>
References: <511329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511329#issuecomment-4276615395
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@sarahec](https://github.com/sarahec): it passed for me and on Hydra: https://hydra.nixos.org/build/326583771 EDIT: your .drv hash seems different, too.

```sh
❯ nix-build -A ruby        
/nix/store/l7m1shyp6zm26pz8lrjwc9mmzf5hd0b1-ruby-3.4.9
❯ nix-build -A ruby --check 
(elided)       
Running phase: installCheckPhase
error: derivation '1xamh6nmd4caf224dh3bkliqypr73bk3-ruby-3.4.9.drv' may not be deterministic: outputs differ
         output '/nix/store/l7m1shyp6zm26pz8lrjwc9mmzf5hd0b1-ruby-3.4.9' differs
```

This is on staging-next@upstream as of about an hour ago. Something may have changed.
