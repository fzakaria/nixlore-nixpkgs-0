From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add taws package
Date: Thu, 16 Apr 2026 23:29:37 +0000
Message-ID: <506812.rc3096969071@nixpkgs.nixlore.dev>
In-Reply-To: <506812.patch.452d0f08586a@nixpkgs.nixlore.dev>
References: <506812@nixpkgs.nixlore.dev> <506812.patch.452d0f08586a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506812#discussion_r3096969071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  openssl,
> +  makeWrapper,
> +  ssm-session-manager-plugin ? null,

```suggestion
  ssm-session-manager-plugin,
```
