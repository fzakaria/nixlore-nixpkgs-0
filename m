From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] peertube: 8.1.5 -> 8.1.8
Date: Sat, 23 May 2026 19:00:38 +0000
Message-ID: <523443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523443
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains an important security fix!

v7 (nixos stable) is affected too, but there is no patch release for v7. I asked for one: https://github.com/Chocobozzz/PeerTube/issues/7622 but I don't know if upstream will provide one.

I think we should mark the v7 package on stable as insecure rather than backport it. What do you think?

I did not build the package because I don't have enough resources on my laptop, but it's only a patch version bump so it should be fine.

@immae @Izorkin @stevenroose

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523443
base-commit: 024bb36724fdd7d36aaeb0faabc0efd07faf4a18
