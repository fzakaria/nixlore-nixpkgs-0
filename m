From: "jesseylin" <jesseylin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia-bin: remove upstream tests in installCheck
Date: Wed, 30 Jul 2025 19:24:00 +0000
Message-ID: <429669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429669
X-GitHub-Login: jesseylin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making this issue mostly for some clarity on my part. Is there a reason we should run the full upstream test suite when installing julia-bin, which just involves downloading their pre-built binary anyways? The upstream Julia test suite tests a lot of numerical libraries and in general takes like hours to run. Perhaps it could be removed or streamlined?

https://github.com/NixOS/nixpkgs/blob/e21e8ef3d1024e1960731d612c6bb0427e2cfad9/pkgs/development/compilers/julia/generic-bin.nix#L121-L131

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429669
