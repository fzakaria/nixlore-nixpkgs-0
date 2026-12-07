From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.homewhiz: 0.5.27 -> 0.5.30
Date: Mon, 07 Dec 2026 23:50:55 +0000
Message-ID: <597030.rc4833793463@nixpkgs.nixlore.dev>
In-Reply-To: <597030.patch.833803018d0d@nixpkgs.nixlore.dev>
References: <597030@nixpkgs.nixlore.dev> <597030.patch.833803018d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597030#discussion_r4833793463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix b/pkgs/servers/home-assistant/custom-components/homewhiz/package.nix
> @@ -2,25 +2,29 @@
> [...]
> +  version = "0.5.30";
>  
>    src = fetchFromGitHub {
>      owner = "home-assistant-HomeWhiz";
>      repo = "home-assistant-HomeWhiz";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-r8+1y6QruTdRr0XLy2jqD46VomvnkLwFoXp69d+lyzk=";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
