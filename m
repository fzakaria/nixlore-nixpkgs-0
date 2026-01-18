From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stock-tui: init at 0.1.0
Date: Sun, 18 Jan 2026 05:51:10 +0000
Message-ID: <480913.rc2702143444@nixpkgs.nixlore.dev>
In-Reply-To: <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
References: <480913@nixpkgs.nixlore.dev> <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480913#discussion_r2702143444
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stock-tui/package.nix b/pkgs/by-name/st/stock-tui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildGoModule {
> +  pname = "stock-tui";
> +  version = "0-unstable-2024-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "ni5arga";
> +    repo = "stock-tui";
> +    rev = "v0.1.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
