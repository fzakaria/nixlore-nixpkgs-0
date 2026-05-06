From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daktari: init at 0.0.319
Date: Wed, 06 May 2026 23:52:31 +0000
Message-ID: <503764.rc3198189226@nixpkgs.nixlore.dev>
In-Reply-To: <503764.patch.e1489edcf0e2@nixpkgs.nixlore.dev>
References: <503764@nixpkgs.nixlore.dev> <503764.patch.e1489edcf0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503764#discussion_r3198189226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    ];
> +
> +  pythonImportsCheck = [ "daktari" ];
> +
> +  meta = {
> +    description = "Tool to assist in setting up and maintaining developer environments";
> +    homepage = "https://github.com/genio-learn/daktari";
> +    changelog = "https://github.com/genio-learn/daktari/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/genio-learn/daktari/releases/tag/${finalAttrs.src.tag}";
```
