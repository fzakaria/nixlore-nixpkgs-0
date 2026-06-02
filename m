From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: add boltzmannrain to maintainers
Date: Tue, 02 Jun 2026 09:35:00 +0000
Message-ID: <527052.rc3340158505@nixpkgs.nixlore.dev>
In-Reply-To: <527052.patch.7b944799c984@nixpkgs.nixlore.dev>
References: <527052@nixpkgs.nixlore.dev> <527052.patch.7b944799c984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527052#discussion_r3340158505
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmapi/package.nix b/pkgs/by-name/rm/rmapi/package.nix
> @@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
>      homepage = "https://github.com/ddvk/rmapi";
>      changelog = "https://github.com/ddvk/rmapi/blob/v${finalAttrs.version}/CHANGELOG.md";
>      license = lib.licenses.agpl3Only;
> -    maintainers = [ lib.maintainers.nickhu ];
> +    maintainers = with lib.maintainers; [ nickhu boltzmannrain ];

```suggestion
    maintainers = with lib.maintainers; [
      nickhu
      boltzmannrain
    ];
```
