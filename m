From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] undetected-chromedriver: fix homepage metadata
Date: Thu, 29 Jan 2026 08:02:43 +0000
Message-ID: <484989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484989
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The package was inheriting `chromedriver.meta` without overriding `homepage`, causing it to point to Google's ChromeDriver documentation instead of the actual project repository.

## Changes

- Added `homepage = "https://github.com/ultrafunkamsterdam/undetected-chromedriver";` to the meta override block

## Test plan

- Verified the homepage URL is correct for the upstream project

cc @paveloom  @pbsds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/484989
base-commit: fa84b8a5bb9bd224cdd3e0a059b33ac04521d362
