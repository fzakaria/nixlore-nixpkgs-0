From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ego: 1.1.7 -> 1.2.0
Date: Fri, 30 Jan 2026 13:01:42 +0000
Message-ID: <478036.rc2746162399@nixpkgs.nixlore.dev>
In-Reply-To: <478036.patch.b66f8d283d97@nixpkgs.nixlore.dev>
References: <478036@nixpkgs.nixlore.dev> <478036.patch.b66f8d283d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478036#discussion_r2746162399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/ego/package.nix b/pkgs/by-name/eg/ego/package.nix
> @@ -4,33 +4,43 @@
> [...]
>    pname = "ego";
> -  version = "1.1.7";
> +  version = "1.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "intgr";
>      repo = "ego";
>      rev = version;

```suggestion
    tag = version;
```
