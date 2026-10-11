From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/strings: remove misleading comment in concatLines
Date: Sun, 11 Oct 2026 11:59:07 +0000
Message-ID: <572782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572782
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any element that is not a string will be implicitly converted to a string.

This is not true in general (e.g. integers are not converted to strings), and the sense in which it is true is not specific to this function.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572782
base-commit: 55b64f6f6db46679639a19f972186b4583a2bef6
