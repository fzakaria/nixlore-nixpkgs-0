From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: guard CUDA-related `meta.problems` behind `cudaSupport`
Date: Sun, 15 Nov 2026 11:12:50 +0000
Message-ID: <583831.c6893464429@nixpkgs.nixlore.dev>
In-Reply-To: <583831@nixpkgs.nixlore.dev>
References: <583831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583831#issuecomment-6893464429
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and now ofborg finds a third hash 🤦:
```
error: hash mismatch in fixed-output derivation '/nix/store/cg64zs9fs73vvvh7qhcr41yiaavn06b0-xla-0-unstable-2026-02-21-deps.tar.drv':
         specified: sha256-wbLvzCLpFw4+QF86zIBroAeFrwqUTe31aJV7tcjhSZE=
            got:    sha256-Cf8g3RwhN6OzlD4MupkAS9dCIFZAvZvi9txnY5Hlq4w=
```

This is still unrelated to this PR though.
