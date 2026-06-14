From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 01:43:36 +0000
Message-ID: <523179.rc3408871449@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3408658271@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3408658271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408871449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -158,15 +158,17 @@ in
> [...]
>          ProtectClock = true;
>          ProtectControlGroups = true;
>          ProtectHome = true;
>          ProtectHostname = true;
>          ProtectKernelLogs = true;
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
> -        ProtectProc = "invisible";

From a quick test that seems to work.
