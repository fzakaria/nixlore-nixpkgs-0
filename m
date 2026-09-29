From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentyrian: 2.1.20221123 -> 2.1.20260913, adopt
Date: Tue, 29 Sep 2026 17:43:58 +0000
Message-ID: <567536.rc4136539784@nixpkgs.nixlore.dev>
In-Reply-To: <567536.patch.77814d90fc64@nixpkgs.nixlore.dev>
References: <567536@nixpkgs.nixlore.dev> <567536.patch.77814d90fc64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567536#discussion_r4136539784
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentyrian/package.nix b/pkgs/by-name/op/opentyrian/package.nix
> @@ -49,5 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
>          gpl2Plus # opentyrian
>          unfree # First-party assets we bundle
>        ];
> +    maintainers = with lib.maintainers; [ iedame ];

```suggestion
    maintainers = with lib.maintainers; [ iedame keenanweaver ];
```
