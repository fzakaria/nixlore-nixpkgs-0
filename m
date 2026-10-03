From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: comfyui: torch-bin cannot be substituted, so CUDA means building torch from source
Date: Sat, 03 Oct 2026 21:13:29 +0000
Message-ID: <553299.c5973535366@nixpkgs.nixlore.dev>
In-Reply-To: <553299@nixpkgs.nixlore.dev>
References: <553299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553299#issuecomment-5973535366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue will be gone when the default cuda version is updated to 13. I will accept the PR that addes composePackageExtensions, but none of the other suggestions are really practical. Moving the override to the module just moves the problem. torch-bin also is not easily consumable right now, I needed some fixes for that as well.

Also, we want cuda acceleration in torch, if you are using nvidia and that can only be substituted from 3rd party caches anyhow.
