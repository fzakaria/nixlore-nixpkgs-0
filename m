From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nocturne: 1.2.1 -> 1.2.2
Date: Fri, 05 Jun 2026 15:39:33 +0000
Message-ID: <527518.c4633162052@nixpkgs.nixlore.dev>
In-Reply-To: <527518@nixpkgs.nixlore.dev>
References: <527518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527518#issuecomment-4633162052
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
    # Temporary helper until gdk-pixbuf supports multiple cache files.
    # This will go away, do not use outside Nixpkgs.
    _gdkPixbufCacheBuilder_DO_NOT_USE = callPackage ./gdk-pixbuf-cache-builder.nix { };
```

TIL :eyes:

_I'd assume the nixpkgs workaround would be to build this cache at build time rather than as a custom derivation..._

I can't reproduce your problem, but i verified that this module file makes it to the wrapper. Can you test if this works for you?
