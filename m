From: "Joyuv" <Joyuv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fallout2-ce: fix patch hash
Date: Sun, 03 Aug 2025 00:19:26 +0000
Message-ID: <430496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430496
X-GitHub-Login: Joyuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The hash for the patch used in `fallout2-ce` no longer matches, likely due to upstream changes in GitHub's patch rendering.

This PR updates the patch hash to the correct one, fixing the build.

###### Things done

- [x] Built on x86_64-linux
- [ ] Tested execution of binary (not applicable)
- [x] Ensured the patch still applies cleanly
- [x] Ran `nixpkgs-review` (optional, but useful)

###### Notes

Let me know if maintainers want this patch to be vendored instead of fetched via `fetchpatch2`.

---

cc maintainers of the package (if any listed)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430496
base-commit: 54b5c7b431c4ca500e6f1e139c66e0f91c61a15c
