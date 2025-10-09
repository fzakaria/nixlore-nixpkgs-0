From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg: apply lcevcdec compat patch to 7.1
Date: Thu, 09 Oct 2025 21:15:45 +0000
Message-ID: <450448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450448
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- apply the upstream LCEVC decoder compatibility patch to the 7.1 ffmpeg build so handbrake can build again

## Testing
- nix build .#handbrake

Fixes #450339

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450448
base-commit: 54a538734a5e77bca43dcbe4ad20357b5eb1cffd
