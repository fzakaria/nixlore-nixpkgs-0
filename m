From: "guillaumematheron" <guillaumematheron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.05] flightgear: use forked openscenegraph
Date: Thu, 21 Aug 2025 07:44:06 +0000
Message-ID: <435502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435502
X-GitHub-Login: guillaumematheron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/432102 since this fixed a major bug in flightgear.

As discussed on https://gitlab.com/flightgear/flightgear/-/issues/3106 , version 2024.1.1 of flightgear should be compiled against a version of openscenegraph that was forked from the main project.

This fork includes several fixes such as
https://gitlab.com/flightgear/openscenegraph/-/commit/724ff2ef687d84b266402724239f61a392d36f4c .

(cherry picked from commit d03caf08fd5d86dac822c3916777a018cb1e65a1)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435502
base-commit: 1b16f9d221957fb0171bbe7c02373f97ca4209a4
