From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termpicker: init at 1.5.2
Date: Sun, 01 Mar 2026 02:36:03 +0000
Message-ID: <434142.rc2868246273@nixpkgs.nixlore.dev>
In-Reply-To: <434142.patch.0e5524818e4d@nixpkgs.nixlore.dev>
References: <434142@nixpkgs.nixlore.dev> <434142.patch.0e5524818e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434142#discussion_r2868246273
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termpicker/package.nix b/pkgs/by-name/te/termpicker/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  makeWrapper,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "termpicker";
> +  version = "1.4.1";

[v1.5.1](https://github.com/ChausseBenjamin/termpicker/releases/tag/v1.5.1) is out if you wanna bump
