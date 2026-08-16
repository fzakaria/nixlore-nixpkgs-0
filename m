From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: comfyui: torch-bin cannot be substituted, so CUDA means building torch from source
Date: Sun, 16 Aug 2026 12:44:57 +0000
Message-ID: <553299.c5307498028@nixpkgs.nixlore.dev>
In-Reply-To: <553299@nixpkgs.nixlore.dev>
References: <553299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553299#issuecomment-5307498028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comfyui disables GPU support if it is not cuda 13, so that is required until we bump the default.

I compile it myself, takes roughly 2 hours.

What ollama does is annoying as the update bot always opens PRs for multiple packages even if they are truly the same and it also makes things harder as you need to add overrides to all dependencies which also need cuda.

Feel free to do a PR with lib.composeExtensions, that is indeed an oversight on my end.
