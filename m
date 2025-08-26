From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: fix build
Date: Tue, 26 Aug 2025 20:18:49 +0000
Message-ID: <437203.c3225608640@nixpkgs.nixlore.dev>
In-Reply-To: <437203@nixpkgs.nixlore.dev>
References: <437203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437203#issuecomment-3225608640
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, ofborg fails with:

```
This check is not blocking, but it is recommended to fix the issue.
Finished composerVendorCheckHook
Running phase: installPhase
Executing composerVendorInstallHook
Finished composerVendorInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/272kmh8aaga9np02rrxpq92q62k69qhx-invoiceplane-composer-vendor-1.6.3
checking for references to /build/ in /nix/store/272kmh8aaga9np02rrxpq92q62k69qhx-invoiceplane-composer-vendor-1.6.3...
error: hash mismatch in fixed-output derivation '/nix/store/kgwmv227immxhhy1xy3lr05kx994a9nq-invoiceplane-composer-vendor-1.6.3.drv':
         specified: sha256-UhdqlJr+ULlEPopXwrztbvxy0/oLM4FEg9wbQ5bC46c=
            got:    sha256-/MLmMtjPW8ceLA0D1DGjgfO9gd6j3OtJ/YBlztB2ZXk=
```

I cannot reproduce this hash locally, not even with a fresh build `vendorHash = "";`.
