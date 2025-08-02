From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpeditor: move to by-name, cleanup
Date: Sat, 02 Aug 2025 18:17:59 +0000
Message-ID: <430427.rc2249344726@nixpkgs.nixlore.dev>
In-Reply-To: <430427.patch.c3ab7634ed3e@nixpkgs.nixlore.dev>
References: <430427@nixpkgs.nixlore.dev> <430427.patch.c3ab7634ed3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430427#discussion_r2249344726
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpeditor/package.nix b/pkgs/by-name/cp/cpeditor/package.nix
> @@ -2,25 +2,22 @@
> [...]
>    pname = "cpeditor";
>    version = "7.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "cpeditor";
>      repo = "cpeditor";
> -    rev = version;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
while we're at it
