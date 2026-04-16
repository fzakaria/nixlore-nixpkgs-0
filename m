From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Thu, 16 Apr 2026 22:38:39 +0000
Message-ID: <509346.rc3096783342@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3095383930@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3095383930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3096783342
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        };
> +
> +        script = ''
> +          ${loadSecrets}
> +
> +          ${optionalString (usePostgres && cfg.database.createLocally) ''

ay that's such a good point
