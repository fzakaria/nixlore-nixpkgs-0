From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 28 Dec 2025 17:45:24 +0000
Message-ID: <453557.rc2649835857@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ebc1d390ed9e@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ebc1d390ed9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2649835857
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  meta = {
> +    description = "The account-utils package contains services, utilities and PAM modules, which allow authentication and account management on systems with the NoNewPrivs flag set (no setuid/setgid binaries)";
> +    homepage = "https://github.com/thkukuk/account-utils";
> +    changelog = "https://github.com/thkukuk/account-utils/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      gpl2Only
> +      lgpl21Only

```suggestion
      gpl2Plus
      lgpl21Plus
```

https://github.com/search?q=repo%3Athkukuk%2Faccount-utils+SPDX-License-Identifier&type=code&p=1
