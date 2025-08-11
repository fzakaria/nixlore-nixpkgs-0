From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feyngame: init at 3.0.0
Date: Mon, 11 Aug 2025 11:03:41 +0000
Message-ID: <432696.rc2266356822@nixpkgs.nixlore.dev>
In-Reply-To: <432696.patch.d587dd97fef8@nixpkgs.nixlore.dev>
References: <432696@nixpkgs.nixlore.dev> <432696.patch.d587dd97fef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432696#discussion_r2266356822
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feyngame/package.nix b/pkgs/by-name/fe/feyngame/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    description = "Java-based graphical tool for drawing Feynman diagrams";
> +    homepage = "https://gitlab.com/feyngame/FeynGame";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ ulysseszhan ];
> +    platforms = jre.meta.platforms;
> +    mainProgram = "feyngame";
> +  };
> +

```suggestion
```
