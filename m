From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.covdefaults: init at 2.3.0
Date: Sun, 27 Sep 2026 14:53:13 +0000
Message-ID: <567494.rc4115790860@nixpkgs.nixlore.dev>
In-Reply-To: <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
References: <567494@nixpkgs.nixlore.dev> <567494.patch.ff11fa162838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567494#discussion_r4115790860
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/covdefaults/default.nix b/pkgs/development/python-modules/covdefaults/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "covdefaults" ];
> +
> +  meta = {
> +    description = "A coverage plugin to provide sensible default settings";
> +    homepage = "https://github.com/asottile/covdefaults";
> +    changelog = "https://github.com/kavehtehrani/cloudflare-speed-cli/commits/${src.tag}";

```suggestion
    changelog = "https://github.com/kavehtehrani/cloudflare-speed-cli/commits/${finalAttrs.src.tag}";
```
