From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 17:18:15 +0000
Message-ID: <426493.rc2252142953@nixpkgs.nixlore.dev>
In-Reply-To: <426493.patch.bc661b67431e@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.patch.bc661b67431e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2252142953
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5776,6 +5776,12 @@
>        { fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A"; }
>      ];
>    };
> +  datosh = {

Sorry, if you can split off your maintainer addition to it's own commit that'd be ideal: The change to the maintainer list, then the addition of the module (with you as it's maintainer).
