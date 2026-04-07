From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 07 Apr 2026 17:21:22 +0000
Message-ID: <494870.rc3046738616@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040547735@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040547735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3046738616
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +                ::: {.warning}
> +                This password will be stored in the Nix store in plain text.
> +                Prefer {option}`web.serverPasswordFile` instead.
> +                :::
> +              '';
> +            };
> +

Should we remove the specific password in the Nix expression? I think it can make the testing module much easier. What do you think? Or does it add too much attack surface?
