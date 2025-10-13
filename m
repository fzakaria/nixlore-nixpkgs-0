From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud-notify_push: automatically install notify_push nextcloud app
Date: Mon, 13 Oct 2025 01:01:59 +0000
Message-ID: <451501.rc2425063913@nixpkgs.nixlore.dev>
In-Reply-To: <451501.rc2425008407@nixpkgs.nixlore.dev>
References: <451501@nixpkgs.nixlore.dev> <451501.rc2425008407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451501#discussion_r2425063913
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -160,6 +160,13 @@ in
>      };
>  
>      services = lib.mkMerge [

Idk, but I've removed it. @SuperSandro2000 do you know any specific reason this was done with a `mkMerge`?
