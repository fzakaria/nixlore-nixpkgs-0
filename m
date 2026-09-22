From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fooyin: 0.12.6 -> 0.13.1
Date: Tue, 22 Sep 2026 12:18:56 +0000
Message-ID: <565675.rc4071506536@nixpkgs.nixlore.dev>
In-Reply-To: <565675.patch.96912551fa1e@nixpkgs.nixlore.dev>
References: <565675@nixpkgs.nixlore.dev> <565675.patch.96912551fa1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565675#discussion_r4071506536
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
> @@ -89,7 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
>      downloadPage = "https://github.com/fooyin/fooyin";
>      mainProgram = "fooyin";
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [ peterhoeg ];
> +    maintainers = with lib.maintainers; [
> +      peterhoeg
> +      alden

```suggestion
      alden
      keenanweaver
```

Please add me as well.
