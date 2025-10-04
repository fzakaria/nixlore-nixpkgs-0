From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovhcloud-cli: init at 0.5.0
Date: Sat, 04 Oct 2025 01:10:53 +0000
Message-ID: <448312.rc2403637451@nixpkgs.nixlore.dev>
In-Reply-To: <448312.patch.74728b8b4ef8@nixpkgs.nixlore.dev>
References: <448312@nixpkgs.nixlore.dev> <448312.patch.74728b8b4ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448312#discussion_r2403637451
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ovhcloud-cli/package.nix b/pkgs/by-name/ov/ovhcloud-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  nix-update-script,
> +  testers,
> +}:

```diff
{
  lib,
- stdenv,
  buildGoModule,
  fetchFromGitHub,
  installShellFiles,
- nix-update-script,
  testers,
}:
```
Some unused arguments
