From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.allmytoes: init at 0-unstable-2025-11-22
Date: Sat, 13 Jun 2026 06:26:27 +0000
Message-ID: <531247.rc3407541810@nixpkgs.nixlore.dev>
In-Reply-To: <531247.patch.c88d408f308e@nixpkgs.nixlore.dev>
References: <531247@nixpkgs.nixlore.dev> <531247.patch.c88d408f308e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531247#discussion_r3407541810
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/allmytoes/default.nix b/pkgs/by-name/ya/yazi/plugins/allmytoes/default.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:
> +mkYaziPlugin {
> +  pname = "allmytoes.yazi";
> +  version = "0-unstable-2025-11-05";

```suggestion
  version = "0-unstable-2025-11-22";
```
