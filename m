From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 30 May 2026 13:22:45 +0000
Message-ID: <525702.rc3328796484@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3328796484
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/orbit.nix b/nixos/modules/services/monitoring/orbit.nix
> @@ -0,0 +1,200 @@
> [...]
> +            enable = true;
> +            fleetUrl = "https://fleet.example.com";
> +            enrollSecretPath = "/etc/fleet/enroll-secret";
> +
> +            desktop.enable = true;
> +          };
> +        }
> +        ```

Question (not direct suggestion):
Wouldn't this be better in an example instead of a description?
