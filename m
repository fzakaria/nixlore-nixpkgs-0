From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jinja2-cli: 0.8.2 -> 1.0.0
Date: Wed, 18 Feb 2026 21:32:57 +0000
Message-ID: <477993.rc2824569536@nixpkgs.nixlore.dev>
In-Reply-To: <477993.patch.21a27bb6b699@nixpkgs.nixlore.dev>
References: <477993@nixpkgs.nixlore.dev> <477993.patch.21a27bb6b699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477993#discussion_r2824569536
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -44,16 +45,15 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      xml = [ xmltodict ];
>      yaml = [ pyyaml ];
>    };
>  
>    meta = {
> -    description = "CLI for Jinja2";
> +    description = "The CLI for Jinja2";
>      homepage = "https://github.com/mattrobenolt/jinja2-cli";

```suggestion
    homepage = "https://github.com/mattrobenolt/jinja2-cli";
    changelog = "https://github.com/mattrobenolt/jinja2-cli/releases/tag/${src.tag}";
```

Could you also add meta.changelog, please? :)
