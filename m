From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pantheon updates 2026-10-15
Date: Sat, 17 Oct 2026 15:59:00 +0000
Message-ID: <574518.rc4303360674@nixpkgs.nixlore.dev>
In-Reply-To: <574518.patch.0b5cdc17ad72@nixpkgs.nixlore.dev>
References: <574518@nixpkgs.nixlore.dev> <574518.patch.0b5cdc17ad72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574518#discussion_r4303360674
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/elementary-maps/default.nix b/pkgs/desktops/pantheon/apps/elementary-maps/default.nix
> @@ -19,13 +19,13 @@
> [...]
>    pname = "elementary-maps";
> -  version = "8.1.0";
> +  version = "9.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "elementary";
>      repo = "maps";
> -    tag = finalAttrs.version;

`tag` is fine (and in some cases preferred) actually 🤷
