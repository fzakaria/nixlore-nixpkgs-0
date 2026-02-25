From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grind: init at v0.8.1-alpha
Date: Wed, 25 Feb 2026 02:05:02 +0000
Message-ID: <492538.rc2850428961@nixpkgs.nixlore.dev>
In-Reply-To: <492538.patch.9444f970dfc5@nixpkgs.nixlore.dev>
References: <492538@nixpkgs.nixlore.dev> <492538.patch.9444f970dfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492538#discussion_r2850428961
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grind/package.nix b/pkgs/by-name/gr/grind/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Java builds, without the headache";
> +    homepage = "https://github.com/AnharHussainMiah/grind";
> +    downloadPage = "https://github.com/AnharHussainMiah/grind/releases";
> +    changelog = "https://github.com/AnharHussainMiah/grind/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
