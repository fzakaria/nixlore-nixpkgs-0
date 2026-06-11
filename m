From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.2 -> 0.12.3
Date: Thu, 11 Jun 2026 17:02:32 +0000
Message-ID: <530655.rc3397727429@nixpkgs.nixlore.dev>
In-Reply-To: <530655.patch.f6e55319cfe3@nixpkgs.nixlore.dev>
References: <530655@nixpkgs.nixlore.dev> <530655.patch.f6e55319cfe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530655#discussion_r3397727429
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -995,6 +995,54 @@ in
> [...]
> +            "creates a day datetree before a past day"
> +            "creates a day datetree between a past and future day"
> +            "creates a month datetree"
> +            "creates a month datetree after an existing future month"
> +            "creates a month datetree after a past month"
> +            "creates a month datetree before an existing future month"
> +            "creates a month datetree before an existing past month"
> +            "creates a month datetree between a past and future month"

issue: this could break after an update if they change something in the names or add more flaky tests.
We should just delete the offending test files.
