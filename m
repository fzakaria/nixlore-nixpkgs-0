From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docs: nav files need a stable id
Date: Fri, 18 Sep 2026 14:48:33 +0000
Message-ID: <564615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564615
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nav.json gives every group a stable id. We forgot to add the same for files. 

If a file gets renamed the URI in docs.nixos.org would change.

Fix: 

add `id` to nav.json for file leaves.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564615
