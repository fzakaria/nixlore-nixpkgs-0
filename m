From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: add electron team
Date: Thu, 16 Oct 2025 13:40:28 +0000
Message-ID: <451905.rc2435962028@nixpkgs.nixlore.dev>
In-Reply-To: <451905.patch.bbfed5a7348d@nixpkgs.nixlore.dev>
References: <451905@nixpkgs.nixlore.dev> <451905.patch.bbfed5a7348d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451905#discussion_r2435962028
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/chromedriver/generic.nix b/pkgs/development/tools/electron/chromedriver/generic.nix
> @@ -27,9 +27,8 @@ let
> [...]
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.mit;
> -    maintainers = with maintainers; [
> -      liammurphy14
> -      yayayayaka
> +    maintainers = teams.electron.members ++ [
> +      maintainers.liammurphy14
>      ];

```suggestion
    maintainers = with maintainers; [
      liammurphy14
    ];
    teams = [ teams.electron ];
```
