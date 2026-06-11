From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Thu, 11 Jun 2026 14:43:34 +0000
Message-ID: <526979.c4681778095@nixpkgs.nixlore.dev>
In-Reply-To: <526979@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979#issuecomment-4681778095
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed nixpkgs-vet error: 

```
- Attribute `pkgs.vmlinux-to-elf-gui` is a new package with `__structuredAttrs` un
set or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
```

Adding `__structuredAttrs = true;` to the vmlinux-to-elf/package.nix fixes it.

Just a note that the incorrect `pkgs/top-level/all-packages.nix` suggestion in the nixpkgs-vet error was already filed in [this](https://github.com/NixOS/nixpkgs-vet/issues/234) issue.
