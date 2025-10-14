From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fennel-vim: switch to maintained fork
Date: Tue, 14 Oct 2025 17:10:27 +0000
Message-ID: <451985.rc2429894989@nixpkgs.nixlore.dev>
In-Reply-To: <451985.patch.2f8a99685061@nixpkgs.nixlore.dev>
References: <451985@nixpkgs.nixlore.dev> <451985.patch.2f8a99685061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451985#discussion_r2429894989
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -5074,14 +5074,14 @@ final: prev: {
>  
>    fennel-vim = buildVimPlugin {
>      pname = "fennel.vim";
> -    version = "2020-11-15";
> +    version = "2023-01-19";

I mean, 2023 is better than 2020, but I wouldn't call it maintained...
