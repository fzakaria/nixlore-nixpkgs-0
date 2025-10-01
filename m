From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Wed, 01 Oct 2025 14:26:32 +0000
Message-ID: <447604.c3356618928@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3356618928
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is because by default the sandbox is disabled by default on Darwin and system paths can leak into the build. Whereas on Linux the sandbox is enabled and the scripts are failing? Could patchShebangs earlier in the build to avoid this, if it's the problem.
