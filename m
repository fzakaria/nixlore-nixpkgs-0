From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: remove conditionals for Nix < 2.18
Date: Tue, 12 Aug 2025 10:45:43 +0000
Message-ID: <433056.c3178791910@nixpkgs.nixlore.dev>
In-Reply-To: <433056@nixpkgs.nixlore.dev>
References: <433056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433056#issuecomment-3178791910
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI errors, where? I can't see any.
> 
> (currently running nixpkgs-review, let's see what that says, too)

```
       … while evaluating attribute 'args' of derivation 'bootstrap-stage0-glibc-bootstrapFiles'
         at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-core/pkgs/stdenv/generic/make-derivation.nix:510:13:
          509|             builder = attrs.realBuilder or stdenv.shell;
          510|             args =
             |             ^
          511|               attrs.args or [

       error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer
```

You can see the full log here:
- https://logs.ofborg.org/?key=nixos/nixpkgs.433056&attempt_id=afa9b4b9-6d93-40d3-965b-e3fb9e39e702
- https://logs.ofborg.org/?key=nixos/nixpkgs.433056&attempt_id=d59c4ccd-a5e9-4246-ab52-5fecc20bfe0f
