From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebm: allow static build
Date: Mon, 04 May 2026 10:00:48 +0000
Message-ID: <516400.c4370124159@nixpkgs.nixlore.dev>
In-Reply-To: <516400@nixpkgs.nixlore.dev>
References: <516400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516400#issuecomment-4370124159
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(`pkgsStatic.shaka-packager` only fails because python3 protobuf is broken for static builds, so irrelevant)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516400 --additional-package pkgsStatic.shaka-packager`
Commit: `e9a77a7cfeee23175726ab6e0b10abf2f5259e57`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsStatic.shaka-packager

  :white_check_mark: 4 packages built:

- dash-mpd-cli
- libwebm
- libwebm.dev
- shaka-packager
