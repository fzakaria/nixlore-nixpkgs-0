From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] voiceio: init at 1.18.3
Date: Fri, 13 Nov 2026 04:02:21 +0000
Message-ID: <587500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587500
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #586055, which GitHub closed when the head branch was force-pushed during the squash requested in review.

- One package: `pkgs/by-name/vo/voiceio/package.nix`, plus the maintainer entry in `maintainers/maintainer-list.nix`.
- Version 1.18.3. The `fetchFromGitHub` hash was verified with `nix-prefetch-url --unpack` and an independent from-scratch NAR serializer.
- `finalAttrs` pattern, real maintainer, licence note covering the bundled Silero VAD model and the runtime-downloaded Whisper/Parakeet weights.
- History squashed as requested: the review-comment fixes (c7d03e20) are folded into the init commit; the follow-ups add `pygobject3` to the package python deps and document why `VOICEIO_SYSTEM_PYTHON` is pinned.

Eval and lint checks pass.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587500
base-commit: 5b65140b564ed793d605f36a91d4066251bca27c
