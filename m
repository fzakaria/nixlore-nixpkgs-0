From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: init at 2026.07.29
Date: Wed, 02 Dec 2026 16:20:57 +0000
Message-ID: <550965.rc4772689180@nixpkgs.nixlore.dev>
In-Reply-To: <550965.patch.798094e57255@nixpkgs.nixlore.dev>
References: <550965@nixpkgs.nixlore.dev> <550965.patch.798094e57255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550965#discussion_r4772689180
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwndbg/package.nix b/pkgs/by-name/pw/pwndbg/package.nix


this should fix the errors

```stdenv.mkDerivation (finalAttrs: {
  pname = "pwndbg";
  version = pwndbgLib.version;

  strictDeps = true;
  __structuredAttrs = true;

  dontUnpack = true;

  nativeBuildInputs = [ makeBinaryWrapper ];
