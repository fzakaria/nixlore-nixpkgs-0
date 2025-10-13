From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Mon, 13 Oct 2025 11:33:18 +0000
Message-ID: <451501.rc2426066828@nixpkgs.nixlore.dev>
In-Reply-To: <451501.rc2425008407@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev> <451501.rc2425008407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501#discussion_r2426066828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -160,6 +160,13 @@ in
>      };
>  
>      services = lib.mkMerge [

Probably because I didn't do the lib.mkIf later in the attrset.
