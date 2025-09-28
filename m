From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.5.11 -> 1.6.45
Date: Sun, 28 Sep 2025 22:17:24 +0000
Message-ID: <446921.c3344327526@nixpkgs.nixlore.dev>
In-Reply-To: <446921@nixpkgs.nixlore.dev>
References: <446921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446921#issuecomment-3344327526
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine?

Builds, and runs on aarch64-darwin with:

```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure \
  "github:NixOS/nixpkgs/pull/446921/head#code-cursor"
  ```
