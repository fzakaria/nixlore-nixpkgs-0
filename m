From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghosthound: init at 0.1.2
Date: Mon, 28 Sep 2026 11:23:31 +0000
Message-ID: <567693.rc4121560160@nixpkgs.nixlore.dev>
In-Reply-To: <567693.patch.d80499a8c0fb@nixpkgs.nixlore.dev>
References: <567693@nixpkgs.nixlore.dev> <567693.patch.d80499a8c0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567693#discussion_r4121560160
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghosthound/package.nix b/pkgs/by-name/gh/ghosthound/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  meta = {
> +    description = "BloodHound OpenGraph extension that surfaces Active Directory";
> +    homepage = "https://github.com/JVBotelho/ghosthound";
> +    changelog = "https://github.com/JVBotelho/ghosthound/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

```suggestion
    license =
      with lib.licenses; 
      OR [
        asl20
        mit
      ];
```
The default list behavior implies AND, but this package allows either license to be used.
