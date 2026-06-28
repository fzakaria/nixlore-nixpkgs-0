From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ais-catcher: init at 0.70
Date: Sun, 28 Jun 2026 23:57:48 +0000
Message-ID: <535848.rc3488746251@nixpkgs.nixlore.dev>
In-Reply-To: <535848.patch.e34ed0fe1c49@nixpkgs.nixlore.dev>
References: <535848@nixpkgs.nixlore.dev> <535848.patch.e34ed0fe1c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535848#discussion_r3488746251
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/ais-catcher/package.nix b/pkgs/by-name/ai/ais-catcher/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ais-catcher";
> +  version = "0.70";
> +
> +  src = fetchFromGitHub {
> +    owner = "jvde-github";
> +    repo = "AIS-catcher";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
