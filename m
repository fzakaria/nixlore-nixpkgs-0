From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dirlock: init at 0-unstable-2026-09-16
Date: Thu, 17 Sep 2026 16:03:28 +0000
Message-ID: <564027.rc4039003307@nixpkgs.nixlore.dev>
In-Reply-To: <564027.patch.396ed8227f5f@nixpkgs.nixlore.dev>
References: <564027@nixpkgs.nixlore.dev> <564027.patch.396ed8227f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564027#discussion_r4039003307
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirlock/package.nix b/pkgs/by-name/di/dirlock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nix-update-script,
> +  systemd,
> +  pam,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dirlock";
> +  version = "0.0.1";

```suggestion
  version = "0-unstable-2026-09-16";
```
Because upstream hasn't tagged a version, this should be an unstable string.
