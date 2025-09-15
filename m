From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix superfluous use of pname
Date: Mon, 15 Sep 2025 22:03:55 +0000
Message-ID: <441345.rc2350221234@nixpkgs.nixlore.dev>
In-Reply-To: <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
References: <441345@nixpkgs.nixlore.dev> <441345.patch.693d7a42d39c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441345#discussion_r2350221234
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchFromGitHub {
>      owner = "de-vri-es";
> -    repo = pname;
> +    repo = "weechat-autosort";

Isn't `rec` superfluous now?
