From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: simplify imaginary configuration
Date: Fri, 28 Aug 2026 17:16:11 +0000
Message-ID: <556974.rc3882567289@nixpkgs.nixlore.dev>
In-Reply-To: <556974.rc3878730458@nixpkgs.nixlore.dev>
References: <556974@nixpkgs.nixlore.dev> <556974.rc3878730458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556974#discussion_r3882567289
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1624,16 +1626,14 @@ in
> [...]
> -                "OC\\Preview\\Imaginary"
> -                "OC\\Preview\\ImaginaryPDF"
> -                "OC\\Preview\\Krita"
> -                "OC\\Preview\\MarkDown"
> -                "OC\\Preview\\TXT"
> -                "OC\\Preview\\OpenDocument"
> -              ];
> +              preview_format = "webp";

At least not until a very good reason that I don't see provided here.
