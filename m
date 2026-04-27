From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prevent bypassing of merge queue checks
Date: Mon, 27 Apr 2026 00:44:40 +0000
Message-ID: <513826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513826
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the merge queue now, and it’s pretty great. It would be even more great if we could use it to reliably ensure properties and do various checks. Ideally, we would restrict the set of people who can bypass them, as I alluded to in https://github.com/NixOS/nixpkgs/issues/506642 (with [GHSA-67f2-674w-6g63](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-67f2-674w-6g63) on the mind).

This would require solving at least that issue, and probably others; our CI can still sometimes be flaky, `nixpkgs-vet` still has imperfect ratchet checks, and so on. Still, it’s worth tracking as a future improvement to make.

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513826
