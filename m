From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] voxtype: init at 0.4.12
Date: Tue, 13 Jan 2026 23:42:00 +0000
Message-ID: <479367.rc2688463720@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367#discussion_r2688463720
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "voxtype";
> +  version = "0.4.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "peteonrails";
> +    repo = "voxtype";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
