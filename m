From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.ms-toolsai.jupyter: drop synthetic install timestamp
Date: Sun, 06 Dec 2026 18:58:28 +0000
Message-ID: <598415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598415
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs #498630

```diff
-      "publisherDisplayName": "Microsoft",
-      "installedTimestamp": 0
+      "publisherDisplayName": "Microsoft"
```

## Things done

- [x] Fits [CONTRIBUTING.md] and [pkgs/README.md].
- [x] Follows the [automation/AI policy] for draft PRs.
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] VS Code 1.148.0 · `ms-toolsai.jupyter@2025.9.1` · `updateManifestMetadata`
    - Base: `EROFS: read-only file system`
    - Head: `Jupyter activation probe passed` · 0 manifest-write errors

`Assisted-by: Codex (gpt-6.2-sol)`

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598415
base-commit: 5ac553a6686db26c1b8e901bed47565edf369d5a
