From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Sun, 03 May 2026 20:28:53 +0000
Message-ID: <514113.c4367102817@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4367102817
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   nixpkgs.overlays = [
>     (_: prev: {
>       openldap = prev.openldap.overrideAttrs {
>         doCheck = false; # False is a bit more honest on x86_64 systems
>       };
>     })
>   ];
> }
> ```

Does openldap work alright after this? Or is it an unused dependency for you? I imagine Lutris doesn't really care about LDAP too much.
