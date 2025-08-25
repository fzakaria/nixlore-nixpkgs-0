From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minefair: init at 1.5.0
Date: Mon, 25 Aug 2025 10:51:03 +0000
Message-ID: <435044.rc2297777510@nixpkgs.nixlore.dev>
In-Reply-To: <435044.patch.47fd2277580b@nixpkgs.nixlore.dev>
References: <435044@nixpkgs.nixlore.dev> <435044.patch.47fd2277580b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435044#discussion_r2297777510
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minefair/package.nix b/pkgs/by-name/mi/minefair/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "minefair";
> +  version = "1.5.0";
> +  src = fetchFromGitHub {
> +    owner = "LyricLy";
> +    repo = finalAttrs.pname;

Aaa, did i not see that first?

```suggestion
    repo = "minefair";
```
