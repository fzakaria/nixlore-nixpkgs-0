From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmh: adopt package
Date: Fri, 25 Jul 2025 13:40:58 +0000
Message-ID: <427926.rc2231118801@nixpkgs.nixlore.dev>
In-Reply-To: <427926.patch.44b853f7ecba@nixpkgs.nixlore.dev>
References: <427926@nixpkgs.nixlore.dev> <427926.patch.44b853f7ecba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427926#discussion_r2231118801
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
> @@ -20,24 +19,28 @@
> [...]
> -  src = fetchFromSavannah {
> -    repo = "nmh";
> -    rev = finalAttrs.version;
> -    hash = "sha256-ShAdinvBA7guVBhjqTelBRiUzyo5KqHcawlQS9kXtqs=";
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> +    sha256 = "sha256-Nmzgzj+URzAvVWcAkmnIuziC2AjzPu+shbo2fodchhU=";

```suggestion
    hash = "sha256-Nmzgzj+URzAvVWcAkmnIuziC2AjzPu+shbo2fodchhU=";
```
