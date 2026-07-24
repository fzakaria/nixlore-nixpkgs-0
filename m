From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curd: init at 2.0.2
Date: Fri, 24 Jul 2026 17:25:39 +0000
Message-ID: <545259.rc3647050674@nixpkgs.nixlore.dev>
In-Reply-To: <545259.patch.5c4c77e5d8fe@nixpkgs.nixlore.dev>
References: <545259@nixpkgs.nixlore.dev> <545259.patch.5c4c77e5d8fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545259#discussion_r3647050674
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curd/package.nix b/pkgs/by-name/cu/curd/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Watch anime in CLI with AniList Tracking, MAL Integration and Discord RPC";
> +    homepage = "https://github.com/Wraient/curd";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ dageus ];
> +    mainProgram = "curd";
> +    platforms = platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
```
