From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waymore: 6.5 -> 8.7
Date: Mon, 11 May 2026 20:31:18 +0000
Message-ID: <515919.rc3221954023@nixpkgs.nixlore.dev>
In-Reply-To: <515919.patch.c28bb594a3f8@nixpkgs.nixlore.dev>
References: <515919@nixpkgs.nixlore.dev> <515919.patch.c28bb594a3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515919#discussion_r3221954023
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waymore/package.nix b/pkgs/by-name/wa/waymore/package.nix
> @@ -45,7 +52,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    passthru.tests.version = testers.testVersion {

We could get rid of this test in favor of `versionCheckHook`.

```nix
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
```
