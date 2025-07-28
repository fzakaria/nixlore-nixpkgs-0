From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: drop
Date: Mon, 28 Jul 2025 18:13:26 +0000
Message-ID: <429137.rc2237494518@nixpkgs.nixlore.dev>
In-Reply-To: <429137.patch.220fd95d2a8a@nixpkgs.nixlore.dev>
References: <429137@nixpkgs.nixlore.dev> <429137.patch.220fd95d2a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429137#discussion_r2237494518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
> @@ -1,112 +0,0 @@
> [...]
> -  pyyaml,
> -  transformers,
> -  watchdog,
> -
> -  # optional-dependencies
> -  python,
> -  huggingface-hub,
> -  gradio,

Do you think we want to drop some of the dependencies which might where only added for this package?
