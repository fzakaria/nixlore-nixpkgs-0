From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/veilid: rename 'node_id' and remove old defaults
Date: Thu, 02 Oct 2025 01:18:25 +0000
Message-ID: <445600.rc2396395141@nixpkgs.nixlore.dev>
In-Reply-To: <445600.patch.0141e79663db@nixpkgs.nixlore.dev>
References: <445600@nixpkgs.nixlore.dev> <445600.patch.0141e79663db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445600#discussion_r2396395141
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
> @@ -187,18 +187,6 @@ in
>                };
>              };
>              network = {
> -              routing_table = {

Could you add `mkRemovedOptionModule` imports up top?
