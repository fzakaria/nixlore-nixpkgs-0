From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.xcode: add 26
Date: Sat, 20 Sep 2025 08:10:01 +0000
Message-ID: <443493.rc2365426232@nixpkgs.nixlore.dev>
In-Reply-To: <443493.rc2355178430@nixpkgs.nixlore.dev>
References: <443493@nixpkgs.nixlore.dev> <443493.rc2355178430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443493#discussion_r2365426232
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
> @@ -9,6 +9,7 @@ let
>      version: sha256:
>      let
>        xip = "Xcode_" + version + ".xip";
> +      versionNumber = lib.removeSuffix "_Universal" (lib.removeSuffix "_Apple_silicon" version);

[Renamed `version` to `release`. Removed `versionNumber`.](https://github.com/NixOS/nixpkgs/compare/14bbd6a23baf5c71a306d27072fa0e841e66bbcd..6ff2fa06bc649bcad6e39c93d21a010c00d148b3)

Resulted in no changes to the message: https://github.com/NixOS/nixpkgs/pull/443493/files#diff-be17c69bacde616cbce8cc1ee66a05b01c1dbb23005f35f87089328f54006e37R34-R43
