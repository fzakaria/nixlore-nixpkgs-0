From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Wed, 24 Dec 2025 22:52:04 +0000
Message-ID: <472219.c3690584716@nixpkgs.nixlore.dev>
In-Reply-To: <472219@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#issuecomment-3690584716
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nix-formatting do you know what's going on here? The `Lint / treefmt` workflow says

```
warning: error: unable to download 'https://github.com/numtide/treefmt-nix/archive/5b4ee75aeefd1e2d5a1cc43cf6ba65eba75e83e4.tar.gz': HTTP error 504
```

`nix fmt` locally gives me `formatted 0 files (0 changed)`.

----

edit: huh, must've been a transient error. Retriggering CI fixed it.
