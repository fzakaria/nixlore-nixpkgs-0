From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juledoc: init at 0.0.0-unstable-2025-09-09
Date: Tue, 28 Oct 2025 20:15:29 +0000
Message-ID: <456548.rc2470912582@nixpkgs.nixlore.dev>
In-Reply-To: <456548.patch.17fd2ebb8072@nixpkgs.nixlore.dev>
References: <456548@nixpkgs.nixlore.dev> <456548.patch.17fd2ebb8072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456548#discussion_r2470912582
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juledoc/package.nix b/pkgs/by-name/ju/juledoc/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  julec,
> +  clangStdenv,
> +  fetchFromGitHub,
> +}:
> +
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "juledoc";
> +  version = "unstable-2025-09-09";

Version [needs to start with a number](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).

```suggestion
  version = "0.0.0-unstable-2025-09-09";
```
