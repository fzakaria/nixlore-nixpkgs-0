From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libsoup_2_4: drop
Date: Mon, 08 Jun 2026 15:15:24 +0000
Message-ID: <529295.rc3374336769@nixpkgs.nixlore.dev>
In-Reply-To: <529295.rc3371447195@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev> <529295.rc3371447195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295#discussion_r3374336769
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3001,6 +3001,10 @@ with haskellLib;
>      revision = null;
>      editedCabalFile = null;
>    } (warnAfterVersion "0.3.0.0" super.botan-bindings);
> +
> +  # 2026-05-31: Require libsoup 2.4, which has been dropped from Nixpkgs.
> +  gi-soup2 = markBroken super.gi-soup2;
> +  spike = markBroken super.spike;

done, thanks! seems to have worked, but feel free to let me know if i messed something up
