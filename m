From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-freeze: Init at 0.2.2
Date: Sat, 01 Nov 2025 10:02:56 +0000
Message-ID: <455648.rc2483450230@nixpkgs.nixlore.dev>
In-Reply-To: <455648.patch.adaa749c2e01@nixpkgs.nixlore.dev>
References: <455648@nixpkgs.nixlore.dev> <455648.patch.adaa749c2e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455648#discussion_r2483450230
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-freeze/package.nix b/pkgs/by-name/go/go-freeze/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "go-freeze";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "charmbracelet";
> +    repo = "freeze";
> +    rev = "80921ba68140be487382d91b40545ce9044a31b8";

```suggestion
    tag = "v${finalAttrs.version}";
```
