From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 17:04:12 +0000
Message-ID: <494870.rc3040604751@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.d27350a7f7b1@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.d27350a7f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040604751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
> @@ -0,0 +1,478 @@
> [...]
> +          inherit passwordFile;
> +          paths = [ "/opt" ];
> +          timerConfig = null;
> +          web = {
> +            enable = true;
> +            address = "127.0.0.1:9999";
> +            serverPasswordFile = webPasswordFile;
> +          };

We do not need a test for every variation. Can we remove some less important ones?
