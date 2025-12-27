From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpx: init at 1.2.0
Date: Sat, 27 Dec 2025 23:30:14 +0000
Message-ID: <474653.rc2649378997@nixpkgs.nixlore.dev>
In-Reply-To: <474653.patch.b6eca048248e@nixpkgs.nixlore.dev>
References: <474653@nixpkgs.nixlore.dev> <474653.patch.b6eca048248e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474653#discussion_r2649378997
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpx/package.nix b/pkgs/by-name/cp/cpx/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "cpx";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ozacod";
> +    repo = "cpx";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
one small change. we prefer to use tag over rev nowadays
