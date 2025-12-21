From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Sun, 21 Dec 2025 13:02:43 +0000
Message-ID: <472934.rc2637810172@nixpkgs.nixlore.dev>
In-Reply-To: <472934.rc2637784544@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev> <472934.rc2637784544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#discussion_r2637810172
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -0,0 +1,121 @@
> [...]
> +        "network-online.target"
> +      ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        DynamicUser = true;

Actually, nevermind this. I was misunderstanding the level of sandboxing this applies, turns out this should be fine.

I say LGTM. Further improvements can be made later!
