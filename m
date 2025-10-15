From: "iawaknahc" <iawaknahc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fennel-vim: switch to maintained fork
Date: Wed, 15 Oct 2025 15:40:15 +0000
Message-ID: <451985.rc2433074779@nixpkgs.nixlore.dev>
In-Reply-To: <451985.rc2429894989@nixpkgs.nixlore.dev>
References: <451985@nixpkgs.nixlore.dev> <451985.rc2429894989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451985#discussion_r2433074779
X-GitHub-Login: iawaknahc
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

Agree. I force-pushed, and the fork you suggested is used instead. Thank you for finding a more maintained fork!
