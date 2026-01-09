From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/audit{,d}: add `package` option
Date: Fri, 09 Jan 2026 12:58:18 +0000
Message-ID: <476568.rc2676110696@nixpkgs.nixlore.dev>
In-Reply-To: <476568.rc2675693569@nixpkgs.nixlore.dev>
References: <476568@nixpkgs.nixlore.dev> <476568.rc2675693569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476568#discussion_r2676110696
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -101,6 +101,8 @@ in
>    options.security.auditd = {
>      enable = lib.mkEnableOption "the Linux Audit daemon";
>  
> +    package = lib.mkPackageOption pkgs "auditd" { default = "audit"; };

"auditd" is used in the description (meaning "a package with auditd in it"), "audit" is converted into `default = pkgs.audit;`

or still not good?
