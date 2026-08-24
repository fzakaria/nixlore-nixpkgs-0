From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: direct pre-signed download link
Date: Mon, 24 Aug 2026 03:54:32 +0000
Message-ID: <498820.rc3840595442@nixpkgs.nixlore.dev>
In-Reply-To: <498820.rc3832079064@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev> <498820.rc3832079064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820#discussion_r3840595442
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -214,6 +214,7 @@ let
>                'use_ssl' => ${lib.boolToString s3.useSsl},
>                ${lib.optionalString (s3.region != null) "'region' => '${s3.region}',"}
>                'use_path_style' => ${lib.boolToString s3.usePathStyle},
> +              'use_presigned_url' => ${lib.boolToString s3.usePresignedUrl},

It seems that I do not understand your question, then.
