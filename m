From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-scq30: 1.12.0 -> 2.4.0
Date: Wed, 11 Feb 2026 19:21:23 +0000
Message-ID: <478267.rc2795049531@nixpkgs.nixlore.dev>
In-Reply-To: <478267.patch.6cbc5a148267@nixpkgs.nixlore.dev>
References: <478267@nixpkgs.nixlore.dev> <478267.patch.6cbc5a148267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478267#discussion_r2795049531
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-scq30/package.nix b/pkgs/by-name/op/open-scq30/package.nix
> @@ -12,25 +12,34 @@
> [...]
> +  sqlite,
> +  wayland,
> +  libxkbcommon,
> +  libGL,
> +  libx11,
> +  libxcursor,
> +  libxi,
> +  autoPatchelfHook,

```suggestion
  autoPatchelfHook,
  nix-update-script,
```
