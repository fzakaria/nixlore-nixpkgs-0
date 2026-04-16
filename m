From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokscale: init at 2.0.26
Date: Thu, 16 Apr 2026 11:06:29 +0000
Message-ID: <510494.rc3092712725@nixpkgs.nixlore.dev>
In-Reply-To: <510494.patch.ce161a97cd88@nixpkgs.nixlore.dev>
References: <510494@nixpkgs.nixlore.dev> <510494.patch.ce161a97cd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510494#discussion_r3092712725
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokscale/package.nix b/pkgs/by-name/to/tokscale/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tokscale";
> +  version = "2.0.24";
> +
> +  src = fetchFromGitHub {

```suggestion
  version = "2.0.24";

  __structuredAttrs = true;

  src = fetchFromGitHub {
```
