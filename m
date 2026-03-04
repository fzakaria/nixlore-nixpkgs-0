From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Wed, 04 Mar 2026 07:36:45 +0000
Message-ID: <492469.rc2882278729@nixpkgs.nixlore.dev>
In-Reply-To: <492469.rc2881222195@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev> <492469.rc2881222195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#discussion_r2882278729
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/labgrid.nix b/nixos/tests/labgrid.nix
> @@ -0,0 +1,66 @@
> [...]
> +              print(haystack)
> +              print("---")
> +              raise Exception(f"Expected string '{needle}' was not found")
> +
> +      with subtest("Wait for coordinator startup"):
> +          coordinator.start()
> +          coordinator.wait_for_unit("labgrid-coordinator.service")
> +          coordinator.wait_for_open_port(${toString 20408})

resolved in 336b6be1476abc05b56c198f9b344b6c653c912d
