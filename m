From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecl: 18.5 -> 18.7.2
Date: Sun, 28 Jun 2026 12:49:07 +0000
Message-ID: <526104.rc3487892946@nixpkgs.nixlore.dev>
In-Reply-To: <526104.patch.edbec5e22d57@nixpkgs.nixlore.dev>
References: <526104@nixpkgs.nixlore.dev> <526104.patch.edbec5e22d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526104#discussion_r3487892946
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix

@Sigmanificient, which of these are actually still necessary? I built cdecl on `x86_64-linux`, `aarch64-linux` and `x64_64-darwin`. The build works fine without any of those (including the clang specific ones).
