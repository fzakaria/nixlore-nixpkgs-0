From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/audit{,d}: add `package` option
Date: Fri, 09 Jan 2026 10:41:25 +0000
Message-ID: <476568.rc2675696337@nixpkgs.nixlore.dev>
In-Reply-To: <476568.patch.9eefef046efd@nixpkgs.nixlore.dev>
References: <476568@nixpkgs.nixlore.dev> <476568.patch.9eefef046efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476568#discussion_r2675696337
X-GitHub-Login: nikstur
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

```suggestion
            path = lib.getExe' cfg.package "audisp-remote";
```
