From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kratos: 25.4.0 -> 26.2.0
Date: Tue, 31 Mar 2026 11:22:55 +0000
Message-ID: <501715.rc3015246759@nixpkgs.nixlore.dev>
In-Reply-To: <501715.patch.47f346ef6fe6@nixpkgs.nixlore.dev>
References: <501715@nixpkgs.nixlore.dev> <501715.patch.47f346ef6fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501715#discussion_r3015246759
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kratos/package.nix b/pkgs/by-name/kr/kratos/package.nix
> @@ -7,16 +7,16 @@
> [...]
>    pname = "kratos";
> -  version = "25.4.0";
> +  version = "26.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "ory";
>      repo = "kratos";
>      rev = "v${finalAttrs.version}";

Non-blocking nit (this PR didn't even touch it), but generally `tag` is preferred here:

```suggestion
    tag = "v${finalAttrs.version}";
```
