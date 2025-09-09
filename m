From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iocaine: init at 2.5.1
Date: Tue, 09 Sep 2025 02:22:06 +0000
Message-ID: <441137.rc2331830899@nixpkgs.nixlore.dev>
In-Reply-To: <441137.patch.8a9fa0f5e3d3@nixpkgs.nixlore.dev>
References: <441137@nixpkgs.nixlore.dev> <441137.patch.8a9fa0f5e3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441137#discussion_r2331830899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "iocaine";
> +  version = "2.5.1";
> +
> +  src = fetchFromGitea {
> +    domain = "git.madhouse-project.org";
> +    owner = "iocaine";
> +    repo = "iocaine";
> +    rev = "iocaine-${version}";

```suggestion
    tag = "iocaine-${version}";
```
