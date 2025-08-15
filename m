From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Fri, 15 Aug 2025 01:54:20 +0000
Message-ID: <433755.rc2278069356@nixpkgs.nixlore.dev>
In-Reply-To: <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2278069356
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "gophertube";
> +  version = "2.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "KrishnaSSH";
> +    repo = "GopherTube";
> +    rev = "v${version}";
> +    sha256 = "sha256-xsEK+iSobGOxiCx9lkQcxm6SIplTTbnXwP5/RzJQF+Q=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-xsEK+iSobGOxiCx9lkQcxm6SIplTTbnXwP5/RzJQF+Q=";
```
