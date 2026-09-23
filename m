From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcd: init at 1.19.1
Date: Wed, 23 Sep 2026 14:10:38 +0000
Message-ID: <566179.rc4083376545@nixpkgs.nixlore.dev>
In-Reply-To: <566179.patch.b59d2d85a52c@nixpkgs.nixlore.dev>
References: <566179@nixpkgs.nixlore.dev> <566179.patch.b59d2d85a52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566179#discussion_r4083376545
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcd/package.nix b/pkgs/by-name/kc/kcd/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "kcd";
> +  version = "1.19.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "bethropolis";
> +    repo = "kcd";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
