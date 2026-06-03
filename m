From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: link network_aliases.json to /etc/opensnitchd
Date: Wed, 03 Jun 2026 19:12:41 +0000
Message-ID: <525887.rc3351204779@nixpkgs.nixlore.dev>
In-Reply-To: <525887.rc3349901368@nixpkgs.nixlore.dev>
References: <525887@nixpkgs.nixlore.dev> <525887.rc3349901368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525887#discussion_r3351204779
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -207,6 +207,7 @@ in
>        };
>        tmpfiles.rules = [
>          "d ${cfg.settings.Rules.Path} 0750 root root - -"
> +        "L+ /etc/opensnitchd/network_aliases.json - - - - ${cfg.package}/etc/opensnitchd/network_aliases.json"
>          "L+ /etc/opensnitchd/system-fw.json - - - - ${cfg.package}/etc/opensnitchd/system-fw.json"
>        ];

Opened https://github.com/NixOS/nixpkgs/pull/527693 for this
