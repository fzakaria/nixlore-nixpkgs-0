From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Fri, 05 Jun 2026 01:46:00 +0000
Message-ID: <469020.rc3359851005@nixpkgs.nixlore.dev>
In-Reply-To: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3359851005
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -28,40 +24,56 @@ let
> [...]
> +  }
> +  # Default config values only for auto-login
>    // optionalAttrs dmcfg.autoLogin.enable {
>      auto_login_service = "ly-autologin";
> -    auto_login_session = dmcfg.sessionData.autologinSession;
> -    auto_login_user = dmcfg.autoLogin.user;
> +    auto_login_session = "${dmcfg.sessionData.autologinSession}";
> +    auto_login_user = "${dmcfg.autoLogin.user}";

```suggestion
    auto_login_session = dmcfg.sessionData.autologinSession;
    auto_login_user = dmcfg.autoLogin.user;
```
