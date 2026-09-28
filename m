From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Mon, 28 Sep 2026 12:27:30 +0000
Message-ID: <505237.rc4122120845@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.170eac969cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4122120845
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-sim/package.nix b/pkgs/by-name/gz/gz-sim/package.nix
> @@ -0,0 +1,306 @@
> [...]
> +    # --set-default allows user overrides (e.g., nixGL for hardware GL/Vulkan).
> +    #
> +    # Joined into a single string as a workaround for wrap-qt6-apps-hook: its
> +    # setup-hook does `qtWrapperArgs=(${qtWrapperArgs-})`, which under
> +    # __structuredAttrs=true sees qtWrapperArgs as a bash array and truncates
> +    # it to element 0.  Pre-joining into one whitespace-separated string makes
> +    # the re-split reproduce the full token list.  Safe because no arg value
> +    # contains whitespace.

To me, this just seems like an AI-generated paragraph. You're just replicating information from the official Nixpkgs documentation. This isn't necessary.
