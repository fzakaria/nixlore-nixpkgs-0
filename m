From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] async-autotiling: init at 0.1.0
Date: Thu, 23 Oct 2025 08:30:55 +0000
Message-ID: <454816.rc2454341046@nixpkgs.nixlore.dev>
In-Reply-To: <454816.patch.dc08ddd2243f@nixpkgs.nixlore.dev>
References: <454816@nixpkgs.nixlore.dev> <454816.patch.dc08ddd2243f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454816#discussion_r2454341046
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/async-autotiling/package.nix b/pkgs/by-name/as/async-autotiling/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "async-autotiling";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Ruixi-rebirth";
> +    repo = "async-autotiling";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
