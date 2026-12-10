From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 17:39:48 +0000
Message-ID: <597271.rc4876527033@nixpkgs.nixlore.dev>
In-Reply-To: <597271.rc4871594946@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.rc4871594946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4876527033
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -66,12 +103,15 @@ in
>          ProtectKernelLogs = true;
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
>          PrivateDevices = true;
>          PrivateMounts = true;
>          PrivateUsers = true;
> +        CapabilityBoundingSet = "";

Kept some grouping, sorted the hardening part
