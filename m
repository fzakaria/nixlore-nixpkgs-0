From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.1.77 -> 0.1.86
Date: Thu, 22 Jan 2026 08:15:03 +0000
Message-ID: <482054.rc2715784422@nixpkgs.nixlore.dev>
In-Reply-To: <482054.rc2714576672@nixpkgs.nixlore.dev>
References: <482054@nixpkgs.nixlore.dev> <482054.rc2714576672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482054#discussion_r2715784422
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -8,21 +8,21 @@
>    gitMinimal,
>    deno,
>    nix-update-script,
> +  versionCheckHook,
> +  clang,

Thanks fixed!
