From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Sun, 22 Nov 2026 16:36:41 +0000
Message-ID: <576276.rc4658974320@nixpkgs.nixlore.dev>
In-Reply-To: <576276.patch.2373049a061f@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev> <576276.patch.2373049a061f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#discussion_r4658974320
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
> @@ -95,8 +101,14 @@ python312Packages.buildPythonApplication {
> [...]
> +      --prefix PATH : "${
> +        lib.makeBinPath [
> +          texliveMedium
> +          typst
> +        ]
> +      }"
>        --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
> +      --set-default TYPST_ROOT /

Can we control where typst writes with this? Maybe nicer than patching?
