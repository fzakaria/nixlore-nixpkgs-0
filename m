From: "cloudglides" <cloudglides@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lookout: init at 0.3.10
Date: Sat, 15 Aug 2026 17:51:11 +0000
Message-ID: <553047.patch.6ff2c0ef5ed0@nixpkgs.nixlore.dev>
In-Reply-To: <553047@nixpkgs.nixlore.dev>
References: <553047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553047/commits/6ff2c0ef5ed0b5b8df754f4226875a364cdfd786
X-GitHub-Login: cloudglides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hack Club's time-tracking desktop app. Tauri v2 frontend with a Rust
backend that captures periodic screenshots.

The app ships a self-updater through tauri-plugin-updater. Per the
nixpkgs policy of not bundling in-app downloaders, the plugin is
stripped and the updater capability is removed. A stub keeps the
frontend's update hook returning an idle state.

Uses the cargo-tauri.hook with rustPlatform.buildRustPackage and
fetchNpmDeps, following doc/hooks/tauri.section.md and test-app.nix.

Assisted-by: opencode (deepseek-v4-flash)
---
[nixlore: this commit changes 53854 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/6ff2c0ef5ed0b5b8df754f4226875a364cdfd786.patch
