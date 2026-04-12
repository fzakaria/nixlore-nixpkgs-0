From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 20:33:02 +0000
Message-ID: <506150.c4232693156@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4232693156
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this PR has been through a lot of review already, but it's generally more desirable to allow the choice between wrapped and unwrapped by making it two packages. Here's my take on your PR: https://github.com/NixOS/nixpkgs/commit/6e7c94a48115e65f231c6829780276992f73b95b

Notice how your `wrapInFHSEnv` corresponds with the choice between installing/`nix-shell`'ing `mpm-unwrapped` or `mpm` in my version.

(edit: whoops I removed `strictDeps` and `__structuredAttrs`, but apparently latest nixpkgs-vet wants that...)
