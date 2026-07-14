From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ttl: 0.19.1 -> 0.21.0
Date: Tue, 14 Jul 2026 20:08:17 +0000
Message-ID: <539331.rc3582279491@nixpkgs.nixlore.dev>
In-Reply-To: <539331.rc3582087075@nixpkgs.nixlore.dev>
References: <539331@nixpkgs.nixlore.dev> <539331.rc3582087075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539331#discussion_r3582279491
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
> @@ -9,23 +9,26 @@
> [...]
>    nativeBuildInputs = [
>      installShellFiles
>      versionCheckHook
>    ];
> +
>    doInstallCheck = true;
>  
> +  buildNoDefaultFeatures = true;

yeah, probably makes sense to explain that. Done so now
