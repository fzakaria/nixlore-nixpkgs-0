From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6.6's Spectacle OCR not working despite tesseract being installed.
Date: Sat, 07 Mar 2026 14:59:53 +0000
Message-ID: <491913.c4016658566@nixpkgs.nixlore.dev>
In-Reply-To: <491913@nixpkgs.nixlore.dev>
References: <491913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491913#issuecomment-4016658566
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for references:

- tesseract language codes available in nixpkgs can be listed with `nix eval --json github:nixos/nixpkgs/nixos-unstable#tesseract.languages` or, for non-flake user, `nix-instantiate '<nixpkgs>' --attr tesseract.languages`

- to enable all languages in tesseract, set `tesseractLanguages` override to either [`[ "all" ]`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/graphics/tesseract/languages.nix#L168) or [`null`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/graphics/tesseract/wrapper.nix#L9)

see also:
- https://github.com/NixOS/nixpkgs/issues/440907
- https://github.com/NixOS/nixpkgs/issues/315039
