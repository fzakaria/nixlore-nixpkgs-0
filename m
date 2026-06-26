From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsurf: rename to devin-desktop, bump to 3.3.18
Date: Fri, 26 Jun 2026 22:31:33 +0000
Message-ID: <535777.c4813858685@nixpkgs.nixlore.dev>
In-Reply-To: <535777@nixpkgs.nixlore.dev>
References: <535777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535777#issuecomment-4813858685
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the linter:
```sh
- Attribute `pkgs.devin-desktop` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/by-name/de/devin-desktop/package.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
- Attribute `pkgs.devin-desktop` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/by-name/de/devin-desktop/package.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
```
