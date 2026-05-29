From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Fri, 29 May 2026 15:11:40 +0000
Message-ID: <524489.rc3325235424@nixpkgs.nixlore.dev>
In-Reply-To: <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev> <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#discussion_r3325235424
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    homepage = "https://ccswitch.io";
> +    downloadPage = "https://github.com/farion1231/cc-switch";
> +    changelog = "https://github.com/farion1231/cc-switch/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    mainProgram = "cc-switch";
> +    maintainers = with lib.maintainers; [ imcvampire ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
```

Nitpick: a missing `sourceProvenance` implies `fromSource`, and is generally the preferred way of indicating this.
