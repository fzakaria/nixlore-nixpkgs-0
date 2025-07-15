From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 64tass: init at 1.60.3243
Date: Tue, 15 Jul 2025 06:29:22 +0000
Message-ID: <425210.rc2206520828@nixpkgs.nixlore.dev>
In-Reply-To: <425210.patch.2e5f32fc6326@nixpkgs.nixlore.dev>
References: <425210@nixpkgs.nixlore.dev> <425210.patch.2e5f32fc6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425210#discussion_r2206520828
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/64/64tass/package.nix b/pkgs/by-name/64/64tass/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "64tass";
> +  version = "1.60.3243";
> +
> +  src = fetchzip {
> +    url = "mirror://sourceforge/tass64/64tass-${version}-src.zip";

```suggestion
    url = "mirror://sourceforge/tass64/64tass-${finalAttrs.version}-src.zip";
```
