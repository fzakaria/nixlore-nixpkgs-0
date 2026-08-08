From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Sat, 08 Aug 2026 18:13:42 +0000
Message-ID: <536719.rc3741284687@nixpkgs.nixlore.dev>
In-Reply-To: <536719.patch.3af0f0adf803@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev> <536719.patch.3af0f0adf803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#discussion_r3741284687
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/34.json b/pkgs/servers/nextcloud/packages/34.json
> @@ -0,0 +1,482 @@
> [...]
> +    "url": "https://codeberg.org/NextPush/uppush/archive/2.5.0.tar.gz",
> +    "version": "2.5.0",
> +    "description": "Once the mobile phone is connected with NextPush, push notifications can be forwarded to applications implementing UnifiedPush.\n\nMore information about UnifiedPush at https://unifiedpush.org",
> +    "homepage": "",
> +    "licenses": [
> +      "agpl"
> +    ]
> +  },

I have encountered this bug with a failing hash for `uppush`: https://github.com/NixOS/nixpkgs/issues/549938. Should we regenerate the file again?
