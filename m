From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_python3Packages.temporalio:_1.12.0_=E2=86=92_1.?= =?utf-8?q?15.0?=
Date: Mon, 07 Dec 2026 23:33:24 +0000
Message-ID: <431733.rc4833635424@nixpkgs.nixlore.dev>
In-Reply-To: <431733.patch.bb61e94d9259@nixpkgs.nixlore.dev>
References: <431733@nixpkgs.nixlore.dev> <431733.patch.bb61e94d9259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431733#discussion_r4833635424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10329,6 +10329,8 @@ self: super: with self; {
>  
>    nexusformat = callPackage ../development/python-modules/nexusformat { };
>  
> +  nexusrpc = callPackage ../development/python-modules/nexusrpc { };

```suggestion
  nexus-rpc = callPackage ../development/python-modules/nexus-rpc { };
```
