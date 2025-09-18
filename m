From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-language-server: init at 6.16.2
Date: Thu, 18 Sep 2025 15:51:07 +0000
Message-ID: <444038.rc2360013735@nixpkgs.nixlore.dev>
In-Reply-To: <444038.patch.6e616015251a@nixpkgs.nixlore.dev>
References: <444038@nixpkgs.nixlore.dev> <444038.patch.6e616015251a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444038#discussion_r2360013735
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-language-server/package.nix b/pkgs/by-name/pr/prisma-language-server/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +
> +  meta = {
> +    description = "Language server for Prisma";
> +    homepage = "https://github.com/prisma/language-tools#readme";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ mmkaram ];

```suggestion
    maintainers = with lib.maintainers; [ mmkaram ];
    mainProgram = "prisma-language-server";
```
the only executable must be set as `meta.mainProgram`
