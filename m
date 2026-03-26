From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Thu, 26 Mar 2026 23:06:52 +0000
Message-ID: <492341.rc2998164798@nixpkgs.nixlore.dev>
In-Reply-To: <492341.rc2996398592@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.rc2996398592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2998164798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -54,6 +55,15 @@ in
>        '';
>      };
>  
> +    openFirewall = lib.mkOption {

Also since no one opened a PR with 2.8, yet, I am going to give that a try, too.
