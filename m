From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdnsgrep: init at 1.1.2
Date: Mon, 09 Feb 2026 08:55:48 +0000
Message-ID: <486875.rc2781391359@nixpkgs.nixlore.dev>
In-Reply-To: <486875.patch.fb3b077a8289@nixpkgs.nixlore.dev>
References: <486875@nixpkgs.nixlore.dev> <486875.patch.fb3b077a8289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486875#discussion_r2781391359
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdnsgrep/package.nix b/pkgs/by-name/pd/pdnsgrep/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "pdnsgrep";
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "akquinet";
> +    repo = "pdnsgrep";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
