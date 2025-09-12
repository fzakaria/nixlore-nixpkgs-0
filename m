From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yggdrasil-keygen: init at 0.3.0
Date: Fri, 12 Sep 2025 07:59:32 +0000
Message-ID: <440910.rc2343345202@nixpkgs.nixlore.dev>
In-Reply-To: <440910.patch.fd335cc224de@nixpkgs.nixlore.dev>
References: <440910@nixpkgs.nixlore.dev> <440910.patch.fd335cc224de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440910#discussion_r2343345202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/yggdrasil-keygen/package.nix b/pkgs/by-name/yg/yggdrasil-keygen/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "yggdrasil-keygen";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jcgruenhage";
> +    repo = "yggdrasil-keygen";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
