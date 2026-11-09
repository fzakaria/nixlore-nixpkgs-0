From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshstack-cli: init at 0.10.0
Date: Mon, 09 Nov 2026 20:46:33 +0000
Message-ID: <571333.rc4517782667@nixpkgs.nixlore.dev>
In-Reply-To: <571333.patch.54dad6a4a789@nixpkgs.nixlore.dev>
References: <571333@nixpkgs.nixlore.dev> <571333.patch.54dad6a4a789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333#discussion_r4517782667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildGo127Module,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +# go.mod requires go 1.27, which is not yet the default go in nixpkgs.

it is now :)
