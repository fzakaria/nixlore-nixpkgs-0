From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] togo: init at 1.1.0
Date: Tue, 20 Oct 2026 19:09:13 +0000
Message-ID: <433911.rc4329129010@nixpkgs.nixlore.dev>
In-Reply-To: <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev> <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911#discussion_r4329129010
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/togo/package.nix b/pkgs/by-name/to/togo/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:

```suggestion
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  nix-update-script,
  installShellFiles,
}:
```
