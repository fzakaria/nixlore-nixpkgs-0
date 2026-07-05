From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Sun, 05 Jul 2026 08:52:55 +0000
Message-ID: <533995.rc3524584878@nixpkgs.nixlore.dev>
In-Reply-To: <533995.rc3454060621@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev> <533995.rc3454060621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#discussion_r3524584878
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -83,6 +132,18 @@ in
>                default = 7476;
>                description = "The port qui listens on.";
>              };
> +
> +            sessionSecretFile = mkOption {

That would be the cleanest solution. Maintaining backward compatibility, and making the settings uniform for all. Don't know about the code complexity. But if you think you could implement it, go for it.
