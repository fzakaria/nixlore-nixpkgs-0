From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Mon, 15 Dec 2025 18:57:38 +0000
Message-ID: <469082.rc2620493821@nixpkgs.nixlore.dev>
In-Reply-To: <469082.rc2619990056@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev> <469082.rc2619990056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#discussion_r2620493821
X-GitHub-Login: YongDo-Hyun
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

im sure because my self tests and my repo ci system build result is positive
