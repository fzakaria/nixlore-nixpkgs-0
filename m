From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprq: init at 2.4
Date: Sat, 27 Sep 2025 06:18:34 +0000
Message-ID: <445748.rc2383934099@nixpkgs.nixlore.dev>
In-Reply-To: <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
References: <445748@nixpkgs.nixlore.dev> <445748.patch.fdb325008080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445748#discussion_r2383934099
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jprq/package.nix b/pkgs/by-name/jp/jprq/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildGoModule rec {
> +  pname = "jprq";
> +  version = "2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "azimjohn";
> +    repo = "jprq";
> +    tag = "v${version}";

```suggestion
    tag = version;
```
