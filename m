From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fluentd: add environmentFile option
Date: Fri, 20 Nov 2026 19:20:46 +0000
Message-ID: <575059.rc4646694303@nixpkgs.nixlore.dev>
In-Reply-To: <575059.patch.b9a15e585791@nixpkgs.nixlore.dev>
References: <575059@nixpkgs.nixlore.dev> <575059.patch.b9a15e585791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575059#discussion_r4646694303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/fluentd.nix b/nixos/modules/services/logging/fluentd.nix
> @@ -33,6 +33,16 @@ in
>            there available in your config.
>          '';
>        };
> +
> +      envFilePath = lib.mkOption {

```suggestion
      environmentFile = lib.mkOption {
```
