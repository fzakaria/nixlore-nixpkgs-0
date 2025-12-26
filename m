From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: replace `systemd` with `systemdLibs`
Date: Fri, 26 Dec 2025 14:07:14 +0000
Message-ID: <463759.rc2648290966@nixpkgs.nixlore.dev>
In-Reply-To: <463759.patch.6ff94a184696@nixpkgs.nixlore.dev>
References: <463759@nixpkgs.nixlore.dev> <463759.patch.6ff94a184696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463759#discussion_r2648290966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -1,8 +1,6 @@
>  {
>    lib,
>    clangStdenv,
> -  buildPackages,
> -  runCommand,

Nit: I'd put this cleanup in a separate commit.
