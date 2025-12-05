From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vex-tui: init at 2.0.1
Date: Fri, 05 Dec 2025 19:43:11 +0000
Message-ID: <466250.rc2593792872@nixpkgs.nixlore.dev>
In-Reply-To: <466250.r3546112863@nixpkgs.nixlore.dev>
References: <466250@nixpkgs.nixlore.dev> <466250.r3546112863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466250#discussion_r2593792872
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vex-tui/package.nix b/pkgs/by-name/ve/vex-tui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +buildGoModule (finalAttrs: {
> +  pname = "vex-tui";
> +  version = "1.1.1";
> +  src = fetchFromGitHub {
> +    owner = "CodeOne45";
> +    repo = "vex-tui";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
