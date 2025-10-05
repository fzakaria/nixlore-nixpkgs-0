From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: add comprehensive update script
Date: Sun, 05 Oct 2025 11:40:29 +0000
Message-ID: <448824.patch.7a22342409c7@nixpkgs.nixlore.dev>
In-Reply-To: <448824@nixpkgs.nixlore.dev>
References: <448824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448824/commits/7a22342409c7cfee6f8be6618f38a5f96def157a
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adds `passthru.updateScript` that coordinates updates of vLLM and its git dependencies
- Removes `passthru.skipBulkUpdate` since automated updates are now safe
- Updates CUTLASS, FlashMLA, and flash-attention dependencies atomically
---
[nixlore: this commit changes 49119 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/7a22342409c7cfee6f8be6618f38a5f96def157a.patch
