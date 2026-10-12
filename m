From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Mon, 12 Oct 2026 12:37:34 +0000
Message-ID: <561246.rc4248075098@nixpkgs.nixlore.dev>
In-Reply-To: <561246.patch.49f19d413765@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.patch.49f19d413765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r4248075098
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  fetchNpmDeps,
> +  callPackage,
> +  makeWrapper,
> +}:
> +buildDotnetModule (finalAttrs: {
> +  pname = "cleanuparr";
> +  version = "2.10.5";
> +

Is [`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) applicable?
