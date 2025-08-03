From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.136.0 -> 1.137.3
Date: Sun, 03 Aug 2025 16:48:09 +0000
Message-ID: <430306.c3148546441@nixpkgs.nixlore.dev>
In-Reply-To: <430306@nixpkgs.nixlore.dev>
References: <430306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430306#issuecomment-3148546441
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But that would mean we would have to maintain multiple versions of Immich at the same time :/
> 
> @Scrumplex I have limited understanding of nixos. But wouldn't old versions of immich be maintenance-free because they don't change anymore?
> 
> Well, at least every time nixos stable gets upgraded and the old nixos stable gets deprecated, all the older immich state versions can be deprecated or simply removed as well.

i mean there needs to be extra code to support multiple versions like in the [nextcloud](https://github.com/NixOS/nixpkgs/tree/nixos-25.05/pkgs/servers/nextcloud) case.

and even if old immich version isn't moving its dependencies might and it might require to be fixed by removing old version or by doing more maintainence to its dependencies.
