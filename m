From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pythonRelaxBuildSystemHook: init
Date: Thu, 26 Nov 2026 22:00:28 +0000
Message-ID: <590048.rc4713689029@nixpkgs.nixlore.dev>
In-Reply-To: <590048.patch.0f73c6fd99f4@nixpkgs.nixlore.dev>
References: <590048@nixpkgs.nixlore.dev> <590048.patch.0f73c6fd99f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590048#discussion_r4713689029
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1542,6 +1544,54 @@ However, this is done in its own phase, and not dependent on whether [`doCheck =
>  This can also be useful in verifying that the package doesn't assume commonly
>  present packages (e.g. `setuptools`).
>  
> +#### Using pythonRelaxBuildSystemHook {#using-pythonrelaxbuildsystemhook}
> +
> +Upstream often specify version ranges for build system dependencies in their
> +`pyproject.toml` under `[build-system].requires`. When the version of a

"Upstream _repositories/projects_ often specify…"?
