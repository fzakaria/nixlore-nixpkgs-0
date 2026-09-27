From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Sun, 27 Sep 2026 14:55:26 +0000
Message-ID: <526318.rc4115797157@nixpkgs.nixlore.dev>
In-Reply-To: <526318.patch.fc06773d65fd@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev> <526318.patch.fc06773d65fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#discussion_r4115797157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    python3Packages,
>    framework-tool,
> +  frameworkToolPackage ? framework-tool,

```suggestion
```
