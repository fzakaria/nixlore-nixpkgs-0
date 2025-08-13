From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 139.0.7258.66-1 -> 139.0.7258.127-1
Date: Wed, 13 Aug 2025 23:50:04 +0000
Message-ID: <433489.r3118046276@nixpkgs.nixlore.dev>
In-Reply-To: <433489@nixpkgs.nixlore.dev>
References: <433489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433489#pullrequestreview-3118046276
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/alf9fgqaihjjbrqkx32hsmw8ic9fkcs8-vm-test-run-chromium-ungoogled
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433489`
Commit: `1a0b5ddacde7d045c980d926ea6db39b60d23734`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
