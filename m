From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-list: add electron team
Date: Thu, 16 Oct 2025 13:41:00 +0000
Message-ID: <451905.rc2435964832@nixpkgs.nixlore.dev>
In-Reply-To: <451905.patch.bbfed5a7348d@nixpkgs.nixlore.dev>
References: <451905@nixpkgs.nixlore.dev> <451905.patch.bbfed5a7348d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451905#discussion_r2435964832
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -323,11 +323,7 @@ in
> [...]
>      platforms = lib.platforms.linux;
>      license = licenses.mit;
> -    maintainers = with maintainers; [
> -      yayayayaka
> -      teutat3s
> -      tomasajt
> -    ];
> +    maintainers = teams.electron.members;

```suggestion
    teams = [ teams.electron ];
```
