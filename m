From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Wed, 31 Dec 2025 09:07:22 +0000
Message-ID: <472934.rc2655055507@nixpkgs.nixlore.dev>
In-Reply-To: <472934.rc2637784544@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev> <472934.rc2637784544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#discussion_r2655055507
X-GitHub-Login: undefined-landmark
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

That's some useful info. I don't use the feature myself, so I didn't know all of this.

Will leave the module like this for the initial merge. If someone comes along that wants to use this feature, possibly me, I might look into it some more.

Wish you all a happy new year!
