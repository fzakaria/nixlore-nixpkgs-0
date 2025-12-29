From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: replace `systemd` with `systemdLibs`
Date: Mon, 29 Dec 2025 11:14:53 +0000
Message-ID: <463759.rc2650746748@nixpkgs.nixlore.dev>
In-Reply-To: <463759.rc2648290966@nixpkgs.nixlore.dev>
References: <463759@nixpkgs.nixlore.dev> <463759.rc2648290966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463759#discussion_r2650746748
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

> Nit: I'd put this cleanup in a separate commit.

Fixed that in last force push, while also fixing the `webkitgtk` prefix in the commit messages to include an explicit version.
