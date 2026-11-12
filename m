From: "DeltaCalcium" <DeltaCalcium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Thu, 12 Nov 2026 01:13:50 +0000
Message-ID: <583440.rc4545052595@nixpkgs.nixlore.dev>
In-Reply-To: <583440.rc4544834872@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.rc4544834872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4545052595
X-GitHub-Login: DeltaCalcium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,230 @@
> [...]
> +            str
> +            (listOf str)
> +          ]);
> +
> +        options = {
> +          HOST = lib.mkOption {
> +            type = lib.types.str;
> +            default = "0.0.0.0";

I do agree, originally I chose this as it was the upstream default, but it isn't the best idea. Seems like most services default to binding to `127.0.0.1` anyways.
