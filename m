From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helix-health: init at 1.0.3
Date: Sun, 19 Oct 2025 08:03:01 +0000
Message-ID: <453245.rc2442891752@nixpkgs.nixlore.dev>
In-Reply-To: <453245.patch.073b8f189edd@nixpkgs.nixlore.dev>
References: <453245@nixpkgs.nixlore.dev> <453245.patch.073b8f189edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453245#discussion_r2442891752
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-health/package.nix b/pkgs/by-name/he/helix-health/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildGo125Module (finalAttrs: {
> +  pname = "helix-health";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "gunererd";
> +    repo = "helix-health";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
