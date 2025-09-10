From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] audit: 4.1.1-unstable-2025-08-01 -> 4.1.2, cleanup
Date: Wed, 10 Sep 2025 12:50:21 +0000
Message-ID: <441506.rc2336658161@nixpkgs.nixlore.dev>
In-Reply-To: <441506.patch.7d5e1d984bc0@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev> <441506.patch.7d5e1d984bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506#discussion_r2336658161
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -274,6 +270,7 @@ in
>          DefaultDependencies = false;
>          RefuseManualStop = true;
>          ConditionVirtualization = "!container";
> +        RuntimeDirectory = "audit";

i'll also try switching to using the upstream unit here
