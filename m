From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aop: init at 0.6
Date: Thu, 21 May 2026 01:13:36 +0000
Message-ID: <522314.rc3278052640@nixpkgs.nixlore.dev>
In-Reply-To: <522314.patch.54f43b809b86@nixpkgs.nixlore.dev>
References: <522314@nixpkgs.nixlore.dev> <522314.patch.54f43b809b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522314#discussion_r3278052640
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aop/package.nix b/pkgs/by-name/ao/aop/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  buildInputs = [ ncurses ];
> +
> +  postPatch = ''
> +

```suggestion
```
