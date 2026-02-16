From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-color-output: 2.6.1 -> 3.0.1
Date: Mon, 16 Feb 2026 10:52:24 +0000
Message-ID: <490975.rc2811807961@nixpkgs.nixlore.dev>
In-Reply-To: <490975.patch.bc02bf2f21e8@nixpkgs.nixlore.dev>
References: <490975@nixpkgs.nixlore.dev> <490975.patch.bc02bf2f21e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490975#discussion_r2811807961
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
> @@ -7,20 +7,20 @@
> [...]
>    pname = "docker-color-output";
> -  version = "2.6.1";
> +  version = "v3.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "devemio";
>      repo = "docker-color-output";
>      tag = finalAttrs.version;

```suggestion
    tag = "v${finalAttrs.version}";
```
