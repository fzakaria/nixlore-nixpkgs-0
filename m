From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: Fix cross compilation
Date: Sun, 19 Oct 2025 19:37:01 +0000
Message-ID: <451531.rc2443458430@nixpkgs.nixlore.dev>
In-Reply-To: <451531.patch.36114230deea@nixpkgs.nixlore.dev>
References: <451531@nixpkgs.nixlore.dev> <451531.patch.36114230deea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451531#discussion_r2443458430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/miniupnpd/default.nix b/pkgs/tools/networking/miniupnpd/default.nix
> @@ -80,6 +83,9 @@ stdenv.mkDerivation rec {
>      "--vendorcfg"
>      # hardening
>      "--portinuse"

```suggestion
    "--portinuse" # hardening
```
the rest is not part of hardening
