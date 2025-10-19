From: "m-lima" <m-lima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: add runDir option
Date: Sun, 19 Oct 2025 16:24:53 +0000
Message-ID: <453550.rc2443385539@nixpkgs.nixlore.dev>
In-Reply-To: <453550.rc2443367215@nixpkgs.nixlore.dev>
References: <453550@nixpkgs.nixlore.dev> <453550.rc2443367215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453550#discussion_r2443385539
X-GitHub-Login: m-lima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -30,6 +30,13 @@ in
>        default = "localhost";
>        example = "::";
>      };
> +    runDir = lib.mkOption {

I'm ambivalent. I used `runDir` just to match the cli args.
I'll keep it as is unless there's a request for change. Sounds fair?
