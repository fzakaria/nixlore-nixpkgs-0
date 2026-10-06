From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: fix license
Date: Tue, 06 Oct 2026 20:12:12 +0000
Message-ID: <571014.rc4199976254@nixpkgs.nixlore.dev>
In-Reply-To: <571014.patch.f7ee1ea07ff0@nixpkgs.nixlore.dev>
References: <571014@nixpkgs.nixlore.dev> <571014.patch.f7ee1ea07ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571014#discussion_r4199976254
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
> @@ -253,7 +253,7 @@ else
>        meta = commonMeta // {
>          homepage = "https://github.com/openobserve/openobserve";
>          changelog = "https://github.com/openobserve/openobserve/releases/tag/v${finalAttrs.version}";
> -        license = lib.licenses.asl20;
> +        license = lib.licenses.agpl3Only;

```suggestion
        license = lib.licenses.agpl3Plus;
```
e.g. https://github.com/openobserve/openobserve/blob/0d53ecd1d04f962f3ab11b8b3f3f08537673b341/src/main.rs#L6
