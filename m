From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bouncy-ball-3d: init at 1.0
Date: Fri, 25 Sep 2026 10:57:30 +0000
Message-ID: <566806.rc4103842234@nixpkgs.nixlore.dev>
In-Reply-To: <566806@nixpkgs.nixlore.dev>
References: <566806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566806#discussion_r4103842234
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/bouncy-ball-3d/default.nix b/pkgs/kde/third-party/bouncy-ball-3d/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitLab,
> +  kpackage,
> +  libplasma,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bouncy-balls-3d";

```suggestion
  pname = "bouncy-ball-3d";
```
