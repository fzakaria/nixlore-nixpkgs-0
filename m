From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/audit{,d}: add `package` option
Date: Fri, 09 Jan 2026 13:03:15 +0000
Message-ID: <476568.rc2676125691@nixpkgs.nixlore.dev>
In-Reply-To: <476568.rc2675696337@nixpkgs.nixlore.dev>
References: <476568@nixpkgs.nixlore.dev> <476568.rc2675696337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476568#discussion_r2676125691
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -155,23 +157,23 @@ in
>              format = "binary";
>            };
>            remote = {
> -            path = lib.getExe' pkgs.audit "audisp-remote";
> +            path = lib.getExe' config.security.auditd.package "audisp-remote";

it's a generated example and it needs to be verbose. one can't look at the option in Nixos-search and understand what `cfg` means

example: https://github.com/NixOS/nixpkgs/blob/23c33c93317296790b9a94b83e9319afa11c8a2b/nixos/modules/programs/xwayland.nix#L29-L40
