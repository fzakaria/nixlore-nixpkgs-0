From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create `staging-nixos-2x.xx` branches
Date: Thu, 23 Apr 2026 21:46:11 +0000
Message-ID: <512923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512923
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be worthwhile to have these on stable too.

There have been (modulo the discrepancies in the footnote) [6 PRs that went directly to `release-25.11`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+base%3Arelease-25.11+label%3A10.rebuild-nixos-tests+is%3Amerged) (4 of which required bypassing CI),  [3 that went to `staging-next-25.11`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+base%3Astaging-next-25.11+label%3A10.rebuild-nixos-tests+is%3Amerged), and [14 that went to `staging-25.11`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+base%3Astaging-25.11+label%3A10.rebuild-nixos-tests+is%3Amerged).[^1] It would have been nice for many of these to not have to wait a staging cycle, or to be able to pull other NixOS-test-rebuilding changes in with them.

Follow-up to: #437208

Cc: @NixOS/nixpkgs-ci, @NixOS/linux-kernel, and @NixOS/nixos-release-managers

[^1]: Surprised because there aren't any kernel updates listed here? Yeah, I was too! See #512914 :) . You can see kernel updates [here](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+base%3Arelease-25.11+label%3A%226.topic%3A+kernel%22++is%3Amerged).
For the same reason, these numbers are also artificially low because they don't include PRs having between 500 and 1000 rebuilds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512923
