From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.22.1 -> 1.23.1
Date: Wed, 19 Nov 2025 03:09:17 +0000
Message-ID: <462421.c3550496788@nixpkgs.nixlore.dev>
In-Reply-To: <462421@nixpkgs.nixlore.dev>
References: <462421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462421#issuecomment-3550496788
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting hash mismatch on darwin:

```
error: hash mismatch in fixed-output derivation '/nix/store/2l7w1kl203r0mi3qdx6sznlx2bc8msvz-podman-desktop-pnpm-deps.drv':
         specified: sha256-+TAO3L0dLZqzJ+S3kXQKkjVq7BSBBsdx3SgYNevxVfI=
            got:    sha256-LsMwO13JvHc7sjC6FRrYShFxlK7Vy5kbQsQX6On0uOU=
error: Cannot build '/nix/store/hxg1ssh7567ckakqcbansc2c6ddzv22z-podman-desktop-1.23.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c7clfiabznkmypfk7gzfdln5ywgklr25-podman-desktop-1.23.1
```
