From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: simplify imaginary configuration
Date: Fri, 28 Aug 2026 07:28:42 +0000
Message-ID: <556974.rc3878730458@nixpkgs.nixlore.dev>
In-Reply-To: <556974.patch.1ebcbf6142e4@nixpkgs.nixlore.dev>
References: <556974@nixpkgs.nixlore.dev> <556974.patch.1ebcbf6142e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556974#discussion_r3878730458
X-GitHub-Login: provokateurin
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

```suggestion
```
Unrelated change, please remove. Users can just set it themselves if they want to, but we should not use defaults that are different from the defaults in the source code.
