From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Mon, 15 Dec 2025 15:59:39 +0000
Message-ID: <469082.rc2619990056@nixpkgs.nixlore.dev>
In-Reply-To: <469082.patch.b62bdc5fa0ce@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev> <469082.patch.b62bdc5fa0ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#discussion_r2619990056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  version = "0.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Project-Tick";
> +    repo = "ProjT-Launcher";
> +    tag = finalAttrs.version;
> +    hash = "sha256-+josMV3s6g63tLqGNbrBrbrl6Y36+uRmpiVMtbi57Ug=";
> +    fetchSubmodules = true;

Can you make sure we use our zlib,
