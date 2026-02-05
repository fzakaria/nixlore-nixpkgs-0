From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curtail: 1.14.0 -> 1.15.0
Date: Thu, 05 Feb 2026 21:35:23 +0000
Message-ID: <482375.rc2771255129@nixpkgs.nixlore.dev>
In-Reply-To: <482375.patch.bd997312cddc@nixpkgs.nixlore.dev>
References: <482375@nixpkgs.nixlore.dev> <482375.patch.bd997312cddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482375#discussion_r2771255129
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
> @@ -22,14 +22,14 @@
> [...]
>    pyproject = false;
>  
>    src = fetchFromGitHub {
>      owner = "Huluti";
>      repo = "Curtail";
>      tag = version;
> -    sha256 = "sha256-AxQe7abHZp4SRp90fkFbmXf3ZQH3VmxQVkpxRcit+54=";
> +    sha256 = "sha256-1X3isnhl5Lw+iVLM2WdZEaKphLiikBtg5QlSxgQHqy8=";

```suggestion
    hash = "sha256-1X3isnhl5Lw+iVLM2WdZEaKphLiikBtg5QlSxgQHqy8=";
```

If you don't mind
