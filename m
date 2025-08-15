From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/greetd: avoid systemd boot messages interrupt greetd
Date: Fri, 15 Aug 2025 11:24:28 +0000
Message-ID: <433962.rc2278826443@nixpkgs.nixlore.dev>
In-Reply-To: <433962.patch.1ee66ce836d4@nixpkgs.nixlore.dev>
References: <433962@nixpkgs.nixlore.dev> <433962.patch.1ee66ce836d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433962#discussion_r2278826443
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
> @@ -108,6 +108,16 @@ in
>          KeyringMode = "shared";
>  
>          Type = "idle";
> +
> +        StandardInput = "tty";
> +        StandardOutput = "tty";

does all greeters use stderr to output their logs? otherwise lgtm
