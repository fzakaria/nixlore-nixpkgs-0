From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] software-center: init at 0.1.2
Date: Wed, 11 Feb 2026 18:49:55 +0000
Message-ID: <489446.rc2794905163@nixpkgs.nixlore.dev>
In-Reply-To: <489446.patch.10064ffdfbd0@nixpkgs.nixlore.dev>
References: <489446@nixpkgs.nixlore.dev> <489446.patch.10064ffdfbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489446#discussion_r2794905163
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/software-center/package.nix b/pkgs/by-name/so/software-center/package.nix

`finalAttrs` supersedes `rec` 
```suggestion
let
  nixos-appstream-data = callPackage ./nixos-appstream-data.nix { };
in
stdenv.mkDerivation (finalAttrs: {
```
