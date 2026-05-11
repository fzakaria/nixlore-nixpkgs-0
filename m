From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Mon, 11 May 2026 18:16:16 +0000
Message-ID: <515601.c4423518567@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-4423518567
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried before but the CI throws this error as per the new guidelines 
```
error: Cannot build '/nix/store/jqj9099nnp7zkdlkazr6mnky20qwflxr-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m7nzw742pqs5wisj91zqn5430x23pxa2-nixpkgs-vet
       Last 6 log lines:
       > - Attribute `pkgs.gnupg_25_experimental` is a new top-level package using `pkgs.callPackage ./pkgs/tools/security/gnupg/25_experimental.nix { /* ... */ }`.
       >   Please define it in pkgs/by-name/gn/gnupg_25_experimental/package.nix instead.
       >   See `pkgs/by-name/README.md` for more details.
       >   Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.
       >  (NPV-162)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
       For full logs, run:
         nix log /nix/store/jqj9099nnp7zkdlkazr6mnky20qwflxr-nixpkgs-vet.drv
```
