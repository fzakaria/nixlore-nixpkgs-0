From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.1
Date: Wed, 06 May 2026 23:18:08 +0000
Message-ID: <510770.rc3198080582@nixpkgs.nixlore.dev>
In-Reply-To: <510770.patch.2cc9e0965222@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev> <510770.patch.2cc9e0965222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770#discussion_r3198080582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mouser/default.nix b/pkgs/development/python-modules/mouser/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    click
> +    requests
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/sparkmicro/mouser-api/releases/tag/${finalAttrs.version}";
> +    description = "Python API for mouser.com";
> +    homepage = "https://githib.com/sparkmicro/mouser-api/";

```suggestion
    homepage = "https://github.com/sparkmicro/mouser-api/";
```
