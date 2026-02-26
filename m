From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Marry `meta.broken` with `meta.problems`
Date: Thu, 26 Feb 2026 16:00:13 +0000
Message-ID: <494416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494416
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make `meta.broken` use `meta.problems.broken` underneath.
- Deprecate `config.allowBrokenPredicate` in favor of `config.problem.handlers`

Follow-up on https://github.com/NixOS/nixpkgs/pull/478539

## Things done
- [x] Fixed a minor problem with https://github.com/NixOS/nixpkgs/pull/478539, see first commit
- [x] Added tests for both historical and new behavior of `meta.broken`
- [x] Updated Nixpkgs docs
- [x] Added a deprecation warning to `config.allowBrokenPredicate` that only triggers after `meta.problems` is supported in all stable releases

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494416
base-commit: e2a4391ad030548a7e525be2e3a946f156cb6185
