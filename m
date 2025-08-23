From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arttime: init at 2.5.0
Date: Sat, 23 Aug 2025 01:46:35 +0000
Message-ID: <436041.rc2295011756@nixpkgs.nixlore.dev>
In-Reply-To: <436041.patch.51985e28197e@nixpkgs.nixlore.dev>
References: <436041@nixpkgs.nixlore.dev> <436041.patch.51985e28197e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436041#discussion_r2295011756
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arttime/package.nix b/pkgs/by-name/ar/arttime/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "arttime";
> +  version = "2.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "poetaman";
> +    repo = "arttime";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
for a tag use tag
