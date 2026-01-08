From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: disable tests when cudaSupport is enabled
Date: Thu, 08 Jan 2026 11:04:13 +0000
Message-ID: <478028.c3723351475@nixpkgs.nixlore.dev>
In-Reply-To: <478028@nixpkgs.nixlore.dev>
References: <478028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478028#issuecomment-3723351475
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478028 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package open-webui`
Commit: `dd018411654c64d72e68c1c9f65af9863813addf`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- open-webui
- open-webui.dist (open-webui.dist.dist)
