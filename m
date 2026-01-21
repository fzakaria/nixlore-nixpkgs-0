From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bimmer-connected: mark as broken; disable failing test
Date: Wed, 21 Jan 2026 16:25:13 +0000
Message-ID: <482294.rc2713346340@nixpkgs.nixlore.dev>
In-Reply-To: <482294@nixpkgs.nixlore.dev>
References: <482294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482294#discussion_r2713346340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -736,13 +736,6 @@
>          pyspeex-noise
>          zeroconf
>        ];
> -    "bmw_connected_drive" =

We shouldn't edit this file manually. I don't know why upstream hasn't removed the integration yet.
I guess let's mark the package broken after all. Sorry!
