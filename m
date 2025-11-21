From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: add darwin support
Date: Fri, 21 Nov 2025 13:51:38 +0000
Message-ID: <442932.rc2549831003@nixpkgs.nixlore.dev>
In-Reply-To: <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
References: <442932@nixpkgs.nixlore.dev> <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442932#discussion_r2549831003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -21,97 +21,139 @@
> [...]
> +    changelog = "https://github.com/nextcloud/talk-desktop/blob/${version}/CHANGELOG.md";
>      license = lib.licenses.agpl3Only;
>      maintainers = with lib.maintainers; [ kashw2 ];
> -    mainProgram = "nextcloud-talk-desktop";
>      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> -    platforms = [ "x86_64-linux" ];
> +    mainProgram = "nextcloud-talk-desktop";
>    };

```suggestion
  };

```
