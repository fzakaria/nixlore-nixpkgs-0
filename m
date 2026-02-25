From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: init at 0.11.0
Date: Wed, 25 Feb 2026 03:38:39 +0000
Message-ID: <493842.rc2850641420@nixpkgs.nixlore.dev>
In-Reply-To: <493842.patch.479dde79d94f@nixpkgs.nixlore.dev>
References: <493842@nixpkgs.nixlore.dev> <493842.patch.479dde79d94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493842#discussion_r2850641420
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "gogcli";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "steipete";
> +    repo = "gogcli";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
