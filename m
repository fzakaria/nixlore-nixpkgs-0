From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 15:49:25 +0000
Message-ID: <573885.rc4273053997@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.c68c63994746@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.c68c63994746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4273053997
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -188,6 +188,20 @@
>    authentication layer before exposing it to other users.
>  - `services.autobrr.secretFile` has been removed, as autobrr no longer uses a session secret since version 1.82.0. Remove the option from your configuration.
>  
> +- `rocmPackages` has been updated from ROCm 7.2.3 to ROCm 10.1.0 (AMD skipped

7.2.4? https://github.com/NixOS/nixpkgs/pull/572764
