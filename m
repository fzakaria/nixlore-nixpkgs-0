From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Tue, 13 Jan 2026 05:23:46 +0000
Message-ID: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
Update nextflow from 24.08.0-edge to 25.10.2.

Changes:
- Version bump to 25.10.2
- Add shellPath() bash patch for trace support

The shellPath() patch is required for trace wrapper execution when using \`-with-trace\` orresource monitoring features. Without it, trace functionality fails with \`/bin/bash: No suchfile or directory\`.

## Release Notes

https://github.com/nextflow-io/nextflow/releases/tag/v25.10.2

## Things done

- [x] Built on platform(s)
- [x] x86_64-linux
- [x] Tested package functionality
- [x] Ran \`nix-build -A nextflow\`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479574
base-commit: bf922a59c5c9998a6584645f7d0de689512e444c
