From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fmd-server: create new module
Date: Fri, 17 Apr 2026 23:27:13 +0000
Message-ID: <504348.rc3103853892@nixpkgs.nixlore.dev>
In-Reply-To: <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
References: <504348@nixpkgs.nixlore.dev> <504348.patch.92171f0f0236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504348#discussion_r3103853892
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fmd-server.nix b/nixos/modules/services/misc/fmd-server.nix
> @@ -0,0 +1,197 @@
> [...]
> +          ProtectHome = true;
> +          PrivateTmp = true;
> +          PrivateDevices = true;
> +          ProtectClock = true;
> +          ProtectKernelTunables = true;
> +          ProtectKernelModules = true;
> +          ProtectKernelLogs = true;
> +          ProtectControlGroup = true;

"ProtectControlGroups"


https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html?__goaway_challenge=meta-refresh&__goaway_id=ef03a70fc0a4dd83e0a211f29b56a70f#ProtectControlGroups=
