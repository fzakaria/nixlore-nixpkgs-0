From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atac: 0.23.1 -> 0.24.0
Date: Sun, 15 Nov 2026 09:38:50 +0000
Message-ID: <587754.rc4577854609@nixpkgs.nixlore.dev>
In-Reply-To: <587754.patch.0fdc6938d422@nixpkgs.nixlore.dev>
References: <587754@nixpkgs.nixlore.dev> <587754.patch.0fdc6938d422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587754#discussion_r4577854609
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atac/package.nix b/pkgs/by-name/at/atac/package.nix
> @@ -9,23 +9,28 @@
> [...]
>      writableTmpDirAsHomeHook
>      pkg-config
>    ];
>  
> +  checkFlags = [
> +    "--skip=app::business_logic::request::mqtt::client::tests::tls_configuration_builds_with_every_setting"
> +    "--skip=app::business_logic::request::mqtt::client::tests::clients_are_created_without_connecting"
> +  ];

```suggestion

  nativeCheckInputs = [ cacert ];
```
