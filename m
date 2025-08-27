From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Wed, 27 Aug 2025 10:01:58 +0000
Message-ID: <437169.rc2303470459@nixpkgs.nixlore.dev>
In-Reply-To: <437169.patch.a00154fc9aaf@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.patch.a00154fc9aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2303470459
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
> @@ -12,7 +12,6 @@
>  
>      specialisation = {
>        bpfland.configuration.services.scx.scheduler = "scx_bpfland";
> -      central.configuration.services.scx.scheduler = "scx_central";

You should specify in the commit message why you are doing this.
