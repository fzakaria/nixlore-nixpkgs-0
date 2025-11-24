From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: downloads on debian repo are no longer separated by version
Date: Mon, 24 Nov 2025 08:06:30 +0000
Message-ID: <464494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464494
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, each version of the Unity Hub .deb had a different file with a consistent name in the debian repository. However, now all the new versions are named with the same file.... see 3.15.2 in https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/dists/stable/main/binary-amd64/Packages

Do we just scrap the update script and such, and upload every version archive.org again? is there another source I'm missing? Should we contact upstream and how...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464494
