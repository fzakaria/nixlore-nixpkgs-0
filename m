From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jocalsend: init at 1.6.1803
Date: Wed, 20 Aug 2025 01:06:58 +0000
Message-ID: <435106.rc2286731734@nixpkgs.nixlore.dev>
In-Reply-To: <435106.patch.ba7cd35d6dba@nixpkgs.nixlore.dev>
References: <435106@nixpkgs.nixlore.dev> <435106.patch.ba7cd35d6dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435106#discussion_r2286731734
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = {
> +    homepage = "https://git.kittencollective.com/nebkor/joecalsend";
> +    description = "Rust terminal client for Localsend";
> +    changelog = "https://git.kittencollective.com/nebkor/joecalsend/releases/tag/${finalAttrs.src.rev}";
> +    license = with lib.licenses; [ asl20 ];

This is not under Apache license, you got confused with [3P-LICENSE.txt](https://git.kittencollective.com/nebkor/joecalsend/src/branch/main/3P-LICENSE.txt)

[LICENSE.md](https://git.kittencollective.com/nebkor/joecalsend/src/branch/main/LICENSE.md)
The License of the project seems unclear to me, while it appears to be a kinda free license, it is not clear or explicit. I think we could call it unfree redistributable. Would be good to ask upstream though...

```suggestion
    license = with lib.licenses; [ unfreeRedistributable ];
```
