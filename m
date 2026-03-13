From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval/compare: Fix tests
Date: Fri, 13 Mar 2026 23:18:02 +0000
Message-ID: <499704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499704
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/499596 didn't update the tests accordingly

CC @mdaniels5757 

## Things done
- [x] Successfully ran the tests with
  ```
  > nix-instantiate --eval ci/eval/compare/test.nix -A result
  [ ]
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499704
base-commit: 552d86ca7774b864319e365d1c2ef7fe904c63e5
