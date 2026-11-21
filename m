From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.macaulay2: fix homepage
Date: Sat, 21 Nov 2026 09:40:55 +0000
Message-ID: <590966.rc4651832391@nixpkgs.nixlore.dev>
In-Reply-To: <590966.patch.4612428b8f6f@nixpkgs.nixlore.dev>
References: <590966@nixpkgs.nixlore.dev> <590966.patch.4612428b8f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590966#discussion_r4651832391
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/macaulay2/default.nix
> @@ -40,7 +40,7 @@ vimUtils.buildVimPlugin {
>    meta = {
>      inherit (macaulay2.meta) maintainers platforms;
>      description = "Syntax highlighting and key mappings to send code to a running Macaulay2 session.";
> -    homepage = "https://github.com/Macaulay2/M2/tree/stable/M2/Macaulay2/editors/vim";
> +    homepage = "https://github.com/Macaulay2/M2/tree/${src.rev}/M2/Macaulay2/editors/vim";

```suggestion
    homepage = "https://github.com/Macaulay2/M2/tree/${src.tag}/M2/Macaulay2/editors/vim";
```
