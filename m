From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-roborock: 3.8.1 -> 3.8.5
Date: Sun, 30 Nov 2025 09:50:51 +0000
Message-ID: <466412.r3521200013@nixpkgs.nixlore.dev>
In-Reply-To: <466412@nixpkgs.nixlore.dev>
References: <466412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466412#pullrequestreview-3521200013
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice!

## `nixpkgs-review` result for [#466412](https://github.com/NixOS/nixpkgs/pull/466412)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466412`
Commit: [`4789329044d3d298a892fe8cac75d38e44bf0ff8`](https://github.com/NixOS/nixpkgs/commit/4789329044d3d298a892fe8cac75d38e44bf0ff8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4789329044d3d298a892fe8cac75d38e44bf0ff8..pull/466412/head))
Merge: [`4ee4691be61f45221817b368608a26cef888a1ba`](https://github.com/NixOS/nixpkgs/commit/4ee4691be61f45221817b368608a26cef888a1ba)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/19796922784

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist

---

Side note: `tests/test_a01_api.py::test_update_values` seems to be flaky, had to retry it for one system/interpreter combination.

Reviewed-by: thunze <thunze@users.noreply.github.com>
