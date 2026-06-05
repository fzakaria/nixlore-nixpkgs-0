From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Fri, 05 Jun 2026 13:07:00 +0000
Message-ID: <487367.rc3362815793@nixpkgs.nixlore.dev>
In-Reply-To: <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3362815793
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
> @@ -59,6 +63,12 @@ let
>        TimeBasedCredentials = false;
>      };

Should we not remove this from the default if the builtin relay is now recommended? Enabling both by default seems wrong to me.
