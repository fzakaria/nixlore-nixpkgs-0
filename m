From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multios-usb: init at 0.14.2
Date: Sat, 24 Oct 2026 22:38:59 +0000
Message-ID: <563389.rc4368787401@nixpkgs.nixlore.dev>
In-Reply-To: <563389.patch.9b14065994e2@nixpkgs.nixlore.dev>
References: <563389@nixpkgs.nixlore.dev> <563389.patch.9b14065994e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563389#discussion_r4368787401
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multios-usb/package.nix b/pkgs/by-name/mu/multios-usb/package.nix

with `strictDeps = true`, I believe you need this to get `patchShebangs` to replace `#!/usr/bin/env bash` properly

```nix
  buildInputs = [ bash ];
```
