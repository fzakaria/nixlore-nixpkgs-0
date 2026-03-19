From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ramus: init at 2.0.2
Date: Thu, 19 Mar 2026 12:27:18 +0000
Message-ID: <500972.rc2959714902@nixpkgs.nixlore.dev>
In-Reply-To: <500972.patch.a39b911a0bb7@nixpkgs.nixlore.dev>
References: <500972@nixpkgs.nixlore.dev> <500972.patch.a39b911a0bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500972#discussion_r2959714902
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramus/package.nix b/pkgs/by-name/ra/ramus/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  self = stdenv.mkDerivation (finalAttrs: {
> +    pname = "ramus";
> +    version = "2.0.2";
> +
> +    src = fetchFromGitHub {
> +      owner = "Vitaliy-Yakovchuk";
> +      repo = "ramus";
> +      rev = "v${finalAttrs.version}";

```suggestion
      tag = "v${finalAttrs.version}";
```
