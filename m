From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwal: init at 0.41.0
Date: Mon, 09 Mar 2026 22:16:25 +0000
Message-ID: <496963.rc2908220166@nixpkgs.nixlore.dev>
In-Reply-To: <496963.patch.25f0b8839dc5@nixpkgs.nixlore.dev>
References: <496963@nixpkgs.nixlore.dev> <496963.patch.25f0b8839dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496963#discussion_r2908220166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cwal";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nitinbhat972";
> +    repo = "cwal";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
