From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.1.8 -> 8.2.2
Date: Mon, 28 Jul 2025 04:03:03 +0000
Message-ID: <428979.r3060259172@nixpkgs.nixlore.dev>
In-Reply-To: <428979@nixpkgs.nixlore.dev>
References: <428979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428979#pullrequestreview-3060259172
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR updates the Python click package from version 8.1.8 to 8.2.1, including the necessary hash update and addition of a disabled test that fails in the new version.

- Updates click package version from 8.1.8 to 8.2.1
- Updates the corresponding source hash for the new version
- Disables a failing test `test_echo_via_pager` with reference to upstream issue
