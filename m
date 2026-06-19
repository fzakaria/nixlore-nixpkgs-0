From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirge: init at 0.7.7
Date: Fri, 19 Jun 2026 11:21:51 +0000
Message-ID: <533149.rc3442102716@nixpkgs.nixlore.dev>
In-Reply-To: <533149.patch.792ade30e751@nixpkgs.nixlore.dev>
References: <533149@nixpkgs.nixlore.dev> <533149.patch.792ade30e751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533149#discussion_r3442102716
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirge/package.nix b/pkgs/by-name/di/dirge/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  doCheck = false;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Dynamic Intent Resolution Grounding Engine";
> +    homepage = "https://github.com/dirge-code/dirge";
> +    changelog = "https://github.com/dirge-code/dirge/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/dirge-code/dirge/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
