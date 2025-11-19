From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:47:08 +0000
Message-ID: <463237.rc2543174106@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2543118952@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2543118952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543174106
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,110 @@
> +{

Hello,

To clarify the most significant difference and my development goals, ProjT-Launcher's primary motivation is technical modernization and proactive maintenance.

We are not simply interested in cosmetic changes or slight feature differences; our focus is on aggressively addressing the technical debt inherited from the original MultiMC codebase.

Our Central Goal:

    Eliminate Legacy Code: We aim to systematically remove and replace outdated code blocks that are difficult to maintain and prone to bugs, moving towards modern C++ standards. This directly enhances long-term stability and security.

    Embrace Modernity & Innovation: By maintaining a cleaner, more modular codebase, we ensure that the launcher is open to future technological advancements and new features (like updated authentication or platform integration systems) without the technical friction caused by archaic code structures.

    Sustainable Development: This focus on code quality ensures that ProjT-Launcher can be maintained efficiently and reliably for years to come, differentiating it from projects focused solely on feature velocity over code health.

In short, ProjT-Launcher exists to provide a foundation built for the future, offering users a more technically sound and sustainable alternative to the existing launchers.
