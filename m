From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.aws: init at 0-unstable-2023-08-03
Date: Tue, 09 Sep 2025 02:23:29 +0000
Message-ID: <441051.rc2331832249@nixpkgs.nixlore.dev>
In-Reply-To: <441051.patch.154ae2fcd8c9@nixpkgs.nixlore.dev>
References: <441051@nixpkgs.nixlore.dev> <441051.patch.154ae2fcd8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441051#discussion_r2331832249
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/aws.nix b/pkgs/shells/fish/plugins/aws.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "oh-my-fish";
> +    repo = "plugin-aws";
> +    rev = "e53a1de3f826916cb83f6ebd34a7356af8f754d1";
> +    hash = "sha256-l17v/aJ4PkjYM8kJDA0zUo87UTsfFqq+Prei/Qq0DRA=";
> +  };
> +
> +  meta = {
> +    description = " Completions and integrations with the AWS CLI ";

```suggestion
    description = "Completions and integrations with the AWS CLI";
```
