From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iredis: 1.15.2 -> 1.16.1
Date: Fri, 03 Jul 2026 18:37:25 +0000
Message-ID: <537349.rc3521425852@nixpkgs.nixlore.dev>
In-Reply-To: <537349.patch.6cc3d60de204@nixpkgs.nixlore.dev>
References: <537349@nixpkgs.nixlore.dev> <537349.patch.6cc3d60de204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537349#discussion_r3521425852
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
> @@ -37,10 +32,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -    wcwidth
>    ];
>  
> -  nativeCheckInputs = with python3.pkgs; [
> +  nativeCheckInputs = with python3Packages; [
>      freezegun
>      pexpect
>      pytestCheckHook

Would be nice to add a versionCheckHook
