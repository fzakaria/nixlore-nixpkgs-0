From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Tue, 11 Aug 2026 16:48:56 +0000
Message-ID: <549846.rc3759949996@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3759949996
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Traffic shaping and quality-of-experience management platform for ISPs";
> +    homepage = "https://github.com/LibreQoE/LibreQoS";
> +    changelog = "https://github.com/LibreQoE/LibreQoS/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ stepbrobd ];

nit: inline with on one item
```suggestion
    maintainers = [ lib.maintainers.stepbrobd ];
```
