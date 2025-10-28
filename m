From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bencher-cli: init at 0.5.6; Fixes #390884
Date: Tue, 28 Oct 2025 11:46:29 +0000
Message-ID: <455920.rc2469244228@nixpkgs.nixlore.dev>
In-Reply-To: <455920.patch.ee7b29bb76b1@nixpkgs.nixlore.dev>
References: <455920@nixpkgs.nixlore.dev> <455920.patch.ee7b29bb76b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455920#discussion_r2469244228
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bencher-cli/package.nix b/pkgs/by-name/be/bencher-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "bencher-cli";
> +  version = "v0.5.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "bencherdev";
> +    repo = "bencher";
> +    tag = finalAttrs.version;

```suggestion
    tag = "v${finalAttrs.version}";
```
