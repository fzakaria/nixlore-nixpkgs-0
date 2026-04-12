From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 3.1.1-unstable-2025-09-12 -> 3.3.0
Date: Sun, 12 Apr 2026 00:57:14 +0000
Message-ID: <508296.rc3068797866@nixpkgs.nixlore.dev>
In-Reply-To: <508296.rc3068306579@nixpkgs.nixlore.dev>
References: <508296@nixpkgs.nixlore.dev> <508296.rc3068306579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508296#discussion_r3068797866
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -12,24 +12,26 @@
> [...]
> +    hash = "sha256-uT4HfPCpOMZa0/hWQenoFJo1DjjaqdW1SNI5alhBKIM=";
>    };
>  
> -  passthru.tests = {
> -    dashy = nixosTests.dashy;
> +  passthru = {
> +    tests.dashy = nixosTests.dashy;
> +    updateScript = nix-update-script { };

Yes, I used the script to update the package hashes. Actually, more tags just got pushed, so I used the script again:

https://github.com/user-attachments/assets/7070ff84-e08b-4ffe-84cd-2141e4629a8f

`yarn.lock` didn't get updated in these releases, so no changes to that hash.
