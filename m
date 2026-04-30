From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{,jre-}bin-26: init at 26.0.1
Date: Thu, 30 Apr 2026 13:31:59 +0000
Message-ID: <506356.c4352882719@nixpkgs.nixlore.dev>
In-Reply-To: <506356@nixpkgs.nixlore.dev>
References: <506356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506356#issuecomment-4352882719
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting there are some PR check failures here.

The "PR / Lint / commits" failure is just b/c the 2nd commit needs to be squashed into the first.

The "PR / Lint / nixpkgs-vet" failures aren't something I've seen before:

```
- Attribute `pkgs.temurin-bin-26` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (NPV-164)
- Attribute `pkgs.temurin-bin-26` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (NPV-166)
- Attribute `pkgs.temurin-jre-bin-26` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (NPV-164)
- Attribute `pkgs.temurin-jre-bin-26` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```
