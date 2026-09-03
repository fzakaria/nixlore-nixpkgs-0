From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 22:24:15 +0000
Message-ID: <559239.rc3929228770@nixpkgs.nixlore.dev>
In-Reply-To: <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3929228770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
> @@ -236,14 +236,14 @@ in
>  
>      systemd.services.selfoss-update = {
>        serviceConfig = {
> +        Type = "oneshot";

Would be nice to include the rationale in the commit message,
