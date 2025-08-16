From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starkiller: init at 3.0.1
Date: Sat, 16 Aug 2025 02:16:55 +0000
Message-ID: <434083.rc2280141500@nixpkgs.nixlore.dev>
In-Reply-To: <434083.patch.79d6b181c9d7@nixpkgs.nixlore.dev>
References: <434083@nixpkgs.nixlore.dev> <434083.patch.79d6b181c9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434083#discussion_r2280141500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starkiller/package.nix b/pkgs/by-name/st/starkiller/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "starkiller";
> +  version = "3.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "bc-security";
> +    repo = "starkiller";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
