From: "drawnwren" <drawnwren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openblas not compiled with ilp64 on aarch64?
Date: Wed, 19 Nov 2025 21:57:01 +0000
Message-ID: <463303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463303
X-GitHub-Login: drawnwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e642bbaeecdfa824564d273483bed0509667406b/pkgs/development/libraries/science/math/openblas/default.nix#L164

There are considerations for `aarch64` in other parts of the derivation, so maybe I'm missing something? But `aarch64` supports `ilp64` and seems like you'd want the 64 bit symbols if you can have them?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463303
