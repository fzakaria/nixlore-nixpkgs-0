From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Fri, 27 Mar 2026 16:01:39 +0000
Message-ID: <499230.rc3001839780@nixpkgs.nixlore.dev>
In-Reply-To: <499230.r4022145021@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.r4022145021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3001839780
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdudaemon/default.nix b/pkgs/development/python-modules/pdudaemon/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  pname = "pdudaemon";
> +  version = "1.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pdudaemon";
> +    repo = "pdudaemon";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
