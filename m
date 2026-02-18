From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jinja2-cli: 0.8.2 -> 1.0.0
Date: Wed, 18 Feb 2026 21:27:03 +0000
Message-ID: <477993.rc2824549066@nixpkgs.nixlore.dev>
In-Reply-To: <477993.patch.21a27bb6b699@nixpkgs.nixlore.dev>
References: <477993@nixpkgs.nixlore.dev> <477993.patch.21a27bb6b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477993#discussion_r2824549066
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -5,28 +5,29 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "mattrobenolt";
>      repo = "jinja2-cli";
> -    rev = version;
> -    hash = "sha256-67gYt0nZX+VTVaoSxVXGzbRiXD7EMsVBFWC8wHo+Vw0=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

I think we can use `tag` here directly.
