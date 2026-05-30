From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Sat, 30 May 2026 06:21:26 +0000
Message-ID: <466042.c4581943094@nixpkgs.nixlore.dev>
In-Reply-To: <466042@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#issuecomment-4581943094
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ImSapphire Probably not, since it won't find its own port to run on and would just conflict with another instance if two users logged in. I believe as it is running as a single user, it could facilitate multi-user usage if you only run one main instance, whereas running it as a user service would just break it when multiple users log in.

it creates sockets in $XDG_RUNTIME_DIR though, if it isn't running as the current user that would break for any usage that requires the Unix sockets (e.g. actual VR usage with SteamVR or Monado/WiVRn)
