From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workset: init at 0.2.1
Date: Sun, 30 Nov 2025 11:27:17 +0000
Message-ID: <465445.rc2573597795@nixpkgs.nixlore.dev>
In-Reply-To: <465445.patch.8df9ab7ee35d@nixpkgs.nixlore.dev>
References: <465445@nixpkgs.nixlore.dev> <465445.patch.8df9ab7ee35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465445#discussion_r2573597795
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "workset";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fossable";
> +    repo = "workset";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
