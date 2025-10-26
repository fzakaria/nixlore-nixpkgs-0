From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: fix hls-plugin-api, ghcide, lsp-types ambiguity
Date: Sun, 26 Oct 2025 14:38:32 +0000
Message-ID: <455884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455884
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When depending on both `haskell-language-server` and `hls-plugin-api`, we get two copies of `hls-plugin-api`. This PR fixes this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/455884
base-commit: f73993b07e2e2c207a154c4fc836c86213f616da
