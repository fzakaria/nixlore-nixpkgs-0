From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: init at 3.6.1
Date: Mon, 06 Apr 2026 00:47:50 +0000
Message-ID: <503233.rc3037568353@nixpkgs.nixlore.dev>
In-Reply-To: <503233.patch.22249ccb20a9@nixpkgs.nixlore.dev>
References: <503233@nixpkgs.nixlore.dev> <503233.patch.22249ccb20a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503233#discussion_r3037568353
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motrix-next/package.nix b/pkgs/by-name/mo/motrix-next/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    license = with lib.licenses; [
> +      mit
> +      gpl2Plus
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      # bundled a modified aria2
> +      # source available at https://github.com/AnInsomniacy/aria2-builder

Not sure I understand what this comment is about ? Is this a leftover or did I misunderstand something ?
