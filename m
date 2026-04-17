From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telegram-desktop: 6.7.5 -> 6.7.6, _64gram: 1.1.99 -> 1.2.0
Date: Fri, 17 Apr 2026 15:59:33 +0000
Message-ID: <510734.rc3101621685@nixpkgs.nixlore.dev>
In-Reply-To: <510734.patch.4cf02f827ecc@nixpkgs.nixlore.dev>
References: <510734@nixpkgs.nixlore.dev> <510734.patch.4cf02f827ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510734#discussion_r3101621685
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -45,14 +45,14 @@
> [...]
>    pname = "telegram-desktop-unwrapped";
> -  version = "6.7.5";
> +  version = "6.7.6";
>  
>    src = fetchFromGitHub {
>      owner = "telegramdesktop";
>      repo = "tdesktop";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
nit, feel free to ignore
