From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-backgroundremoval: 1.3.7 -> 1.4.1
Date: Wed, 05 Aug 2026 01:24:21 +0000
Message-ID: <545882.r4860240516@nixpkgs.nixlore.dev>
In-Reply-To: <545882@nixpkgs.nixlore.dev>
References: <545882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545882#pullrequestreview-4860240516
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on NixOS unstable (x86_64-linux):

- `nix-build -A obs-studio-plugins.obs-backgroundremoval` at 1.4.1 builds cleanly.
- Pulled it into my system config via an overlay and `nixos-rebuild switch`, then launched OBS 32.1.2 with the updated plugin.
- Added the **Background Removal** effect filter to a V4L2 video capture source: the plugin loads and segments/removes the background correctly in the live preview, and the threshold / contour / smoothing controls all work.

Runtime-verified, not just a build. LGTM 👍

Reviewed-by: randomizedcoder <randomizedcoder@users.noreply.github.com>
