From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Sat, 15 Aug 2026 15:40:12 +0000
Message-ID: <532586.rc3789670669@nixpkgs.nixlore.dev>
In-Reply-To: <532586.patch.b3ff8ae0f8b3@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.patch.b3ff8ae0f8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3789670669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sure.nix b/nixos/tests/web-apps/sure.nix
> @@ -0,0 +1,23 @@
> +_: {
> +  name = "sure";
> +
> +  nodes.machine = _: {

Please use containers
