From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Fri, 19 Jun 2026 18:20:58 +0000
Message-ID: <533148.c4753865290@nixpkgs.nixlore.dev>
In-Reply-To: <533148@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#issuecomment-4753865290
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[8](https://github.com/NixOS/nixpkgs/actions/runs/27797477370/job/82260383725?pr=533148#step:6:189)
- Attribute `pkgs.godot_4_7` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
- Attribute `pkgs.godot_4_7-export-templates-bin` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
- Attribute `pkgs.godot_4_7-export-templates-bin` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
 ```
 
This is annoying, since it's just a new version.

Edit: I had a look for other instances of this happening with new versions or renames, and each time they were fixed rather than ignored.

If we're going to fix this it should be done for all versions with separate commits _before_ the 4.7 commit IMO.
