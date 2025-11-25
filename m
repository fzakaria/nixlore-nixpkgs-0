From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm: init at 1.0.1
Date: Tue, 25 Nov 2025 12:49:13 +0000
Message-ID: <464502.rc2559875399@nixpkgs.nixlore.dev>
In-Reply-To: <464502.patch.c44bd148eee4@nixpkgs.nixlore.dev>
References: <464502@nixpkgs.nixlore.dev> <464502.patch.c44bd148eee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464502#discussion_r2559875399
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm/package.nix b/pkgs/by-name/ss/ssm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildGoModule rec {
> +  pname = "ssm";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "antonjah";
> +    repo = "ssm";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
