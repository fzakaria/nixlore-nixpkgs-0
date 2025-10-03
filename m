From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown-or-switch: init at 1.1.3
Date: Fri, 03 Oct 2025 15:49:38 +0000
Message-ID: <447227.rc2402440180@nixpkgs.nixlore.dev>
In-Reply-To: <447227@nixpkgs.nixlore.dev>
References: <447227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447227#discussion_r2402440180
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shutdown_or_switch/package.nix b/pkgs/by-name/sh/shutdown_or_switch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  kdePackages,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "shutdown_or_switch";
> +  version = "unstable-2025-09-29";

Although there is not tags, from latest commits, the version is 
```suggestion
  version = "1.1.2";
```
