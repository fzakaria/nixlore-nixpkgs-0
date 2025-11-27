From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protols: fix well-known types/imports support
Date: Thu, 27 Nov 2025 01:41:34 +0000
Message-ID: <465302.rc2566926635@nixpkgs.nixlore.dev>
In-Reply-To: <465302.patch.efd21ac08bdb@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev> <465302.patch.efd21ac08bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302#discussion_r2566926635
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protols/package.nix b/pkgs/by-name/pr/protols/package.nix
> @@ -1,21 +1,42 @@
> [...]
> -    hash = "sha256-Wa8xpHaL6cU2tjMr1WJaAc85laJq91uzHuqA0/XmLns=";
> +    hash = "sha256-WHVvcTWMpID6Yxi3/ZEnslZQTphp8ew0U05GTmdBMeg=";
>    };
>  
> -  cargoHash = "sha256-7/4/Kcb7cih7GRzQA2vtQC/KBk9rgmcWor2Ij7c7Cjg=";
> +  cargoHash = "sha256-10DU8/j9+LvT42r4Hyk0kdgQHEtDrZ4FZBQwlSGapPw=";
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```

If you are not using shell variables. It's faster and doesn't require bash.
