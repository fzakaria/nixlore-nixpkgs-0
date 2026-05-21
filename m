From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wren, wren-cli: init at 0.4.0
Date: Thu, 21 May 2026 02:47:08 +0000
Message-ID: <476592.rc3278347572@nixpkgs.nixlore.dev>
In-Reply-To: <476592.patch.42b44fcd6091@nixpkgs.nixlore.dev>
References: <476592@nixpkgs.nixlore.dev> <476592.patch.42b44fcd6091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476592#discussion_r3278347572
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wren/package.nix b/pkgs/by-name/wr/wren/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "wren";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wren-lang";
> +    repo = "wren";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
