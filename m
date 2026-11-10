From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: codex: packaged bubblewrap is not discoverable on PATH
Date: Tue, 10 Nov 2026 13:45:33 +0000
Message-ID: <586096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586096
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With nixpkgs `f4a03c008967841f2a0b3cb7c436fc6fc31671f6`, Codex 0.167.0 warns that Bubblewrap is missing from PATH. The package includes `codex-resources/bwrap`, but does not expose it on PATH.

Expected: packaged Codex discovers its Bubblewrap dependency without requiring a separate user package.

Local configuration adds `pkgs.bubblewrap`; evaluation passes. Runtime validation after activation has not been performed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586096
