From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_27: init at 27.0.0-alpha.0.0.0
Date: Sat, 07 Nov 2026 09:43:59 +0000
Message-ID: <580635.c6705201560@nixpkgs.nixlore.dev>
In-Reply-To: <580635@nixpkgs.nixlore.dev>
References: <580635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580635#issuecomment-6705201560
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/yzqqzf5xkdwgqjh0p9iqldzlrri8vaiw-nixpkgs-vet.drv'...
- Attribute `nodejs-slim_27` is a new top-level package using `callPackage ./pkgs/development/web/nodejs/v27.nix { /* ... */ }`.
  Please define it in pkgs/by-name/no/nodejs-slim_27/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-162)
- Attribute `nodejs_27` is a new top-level package using `callPackage ./pkgs/development/web/nodejs/symlink.nix { /* ... */ }`.
  Please define it in pkgs/by-name/no/nodejs_27/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-162)
- Attribute `nodejs_27` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/development/web/nodejs/symlink.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
- Attribute `nodejs_27` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/development/web/nodejs/symlink.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```

`__structuredAttrs` and `strictDeps` are done in https://github.com/NixOS/nixpkgs/pull/584352, the other failures are expected AFAICT, and therefore should be ignored
