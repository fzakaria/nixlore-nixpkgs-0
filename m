From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: fix unconditional notification action
Date: Sun, 29 Nov 2026 14:51:26 +0000
Message-ID: <582052.rc4731859910@nixpkgs.nixlore.dev>
In-Reply-To: <582052.patch.4f7bcc3c293e@nixpkgs.nixlore.dev>
References: <582052@nixpkgs.nixlore.dev> <582052.patch.4f7bcc3c293e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582052#discussion_r4731859910
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/notification-fix/default.nix b/pkgs/by-name/we/wechat/notification-fix/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 libwechat-notification-fix.so "$out/lib/libwechat-notification-fix.so"
> +
> +    runHook postInstall
> +  '';

add meta.
