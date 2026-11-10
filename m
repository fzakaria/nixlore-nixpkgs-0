From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:16:02 +0000
Message-ID: <583596.rc4526658141@nixpkgs.nixlore.dev>
In-Reply-To: <583596@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526658141
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene-file-transfer/package.nix b/pkgs/by-name/ga/galene-file-transfer/package.nix
> @@ -68,6 +68,7 @@ buildGoModule (finalAttrs: {
>      changelog = "https://github.com/jech/galene-file-transfer/raw/${finalAttrs.src.rev}/CHANGES";
>      license = lib.licenses.mit;
>      platforms = lib.platforms.linux;
> +    teams = with lib.teams; [ ngi ];
>      inherit (galene.meta) maintainers;

```suggestion
    inherit (galene.meta) maintainers teams;
```
