From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Tue, 21 Apr 2026 20:40:49 +0000
Message-ID: <490234.rc3120189906@nixpkgs.nixlore.dev>
In-Reply-To: <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r3120189906
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -78,6 +92,7 @@ in
>    config =
>      let
>        configuration = settingsFormat.generate "server.yml" cfg.settings;
> +      defaultListen = "127.0.0.1:2586";

```suggestion
```
