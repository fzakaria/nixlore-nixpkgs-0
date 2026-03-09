From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{protoletariat,kicad-python}: fix build
Date: Mon, 09 Mar 2026 00:50:42 +0000
Message-ID: <498079.rc2902709697@nixpkgs.nixlore.dev>
In-Reply-To: <498079.patch.fa311c3ba40d@nixpkgs.nixlore.dev>
References: <498079@nixpkgs.nixlore.dev> <498079.patch.fa311c3ba40d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498079#discussion_r2902709697
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10721,6 +10721,8 @@ self: super: with self; {
>  
>    mypy-protobuf = callPackage ../development/python-modules/mypy-protobuf { };
>  
> +  mypy-protobuf-36 = callPackage ../development/python-modules/mypy-protobuf-36 { };

```suggestion
  mypy-protobuf_3_6 = callPackage ../development/python-modules/mypy-protobuf_3_6 { };
```
