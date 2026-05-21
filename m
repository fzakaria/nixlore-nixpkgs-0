From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wslink: 2.5.0 -> 2.5.7
Date: Thu, 21 May 2026 15:19:59 +0000
Message-ID: <522665.rc3282300705@nixpkgs.nixlore.dev>
In-Reply-To: <522665.patch.83e8d505ba5c@nixpkgs.nixlore.dev>
References: <522665@nixpkgs.nixlore.dev> <522665.patch.83e8d505ba5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522665#discussion_r3282300705
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wslink/default.nix b/pkgs/development/python-modules/wslink/default.nix
> @@ -46,7 +39,7 @@ buildPythonPackage (finalAttrs: {
>    meta = {
>      description = "Python/JavaScript library for communicating over WebSocket";
>      homepage = "https://github.com/Kitware/wslink";
> -    changelog = "https://github.com/Kitware/wslink/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/Kitware/wslink/releases/tag/v${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/Kitware/wslink/releases/tag/${finalAttrs.src.tag}";
```
